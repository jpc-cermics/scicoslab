#  Scipad - programmer's editor and debugger for Scilab
#
#  Copyright (C) 2002 -      INRIA, Matthieu Philippe
#  Copyright (C) 2003-2006 - Weizmann Institute of Science, Enrico Segre
#  Copyright (C) 2004-2011 - Francois Vogel
#
#  Localization files ( in tcl/msg_files/) are copyright of the 
#  individual authors, listed in the header of each file
#
# This program is free software; you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation; either version 2 of the License, or
# (at your option) any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with this program; if not, write to the Free Software
# Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.
#
# See the file scipad/license.txt
#

proc checkfornewerscipadversion {} {
# if the elapsed time since the previous check is large enough,
# check the web for an updated Scipad, and pop up a message box
# only in case a new version is available, otherwise shut up
# and silently check again later

    global pad
    global scipadupdatelasttimecheckedsecs scipadupdatecheckinterval
    global ScipadVersion_major ScipadVersion_minor

    set nowsecs [clock seconds]

    if {[expr {$nowsecs - $scipadupdatelasttimecheckedsecs}] > [timeintervalsecs $scipadupdatecheckinterval]} {

        # elapsed time since last check is large enough to allow for a new check
        set webversion [getlatestscipadversioninfofrominternet]
        set scipadupdatelasttimecheckedsecs $nowsecs

        if {$webversion == -1 ||
            (($ScipadVersion_major eq "") || ($ScipadVersion_minor eq ""))} {
            # running in standalone mode with no version numbers set,
            # http package missing, connection problems, unexpected html content,
            # well any issue, do nothing and simply reschedule (below)

        } else {
            # latest version info could be retrieved from the web site

            foreach {webmajor webminor} $webversion {}

            if {(($webmajor == $ScipadVersion_major) && ($webminor > $ScipadVersion_minor)) || \
                  ($webmajor > $ScipadVersion_major)} {
                messageboxscipadversionnewavailable $webmajor $webminor

            } else {
                # Scipad version is up-to-date, or the version on the web is newer
                # (which is not supposed to happen), simply reschedule (below)
            }
        }

    } else {
        # requested time interval has not yet elapsed, simply reschedule (below)
    }

    # repeat the checking with a period equal to the smallest possible
    # time interval so that all values of scipadupdatecheckinterval are covered
    after [expr {[timeintervalsecs smallest] * 1000}] {checkfornewerscipadversion}
}

proc timeintervalsecs {intervalname} {
# compute the time interval in seconds corresponding to $intervalname
# these intervals are approximate: no precautions are taken for different
# number of days in different months, who cares, this is used to decide when
# Scipad has to check the web for an update and does not need to be accurate
# in the same spirit, "never" is defined to be 10 years
    switch $intervalname {
        smallest  {set secs [timeintervalsecs oneminute]}
        oneminute {set secs 60}
        onehour   {set secs [expr {60  * [timeintervalsecs oneminute]}]}
        oneday    {set secs [expr {24  * [timeintervalsecs onehour  ]}]}
        oneweek   {set secs [expr {7   * [timeintervalsecs oneday   ]}]}
        onemonth  {set secs [expr {31  * [timeintervalsecs oneday   ]}]}
        oneyear   {set secs [expr {365 * [timeintervalsecs oneday   ]}]}
        never     {set secs [expr {10  * [timeintervalsecs oneyear  ]}]}
    }
    return $secs
}

proc checkwebfornewerscipadversion {} {
# check the web for availability of a newer Scipad version
# if there is one show it to the user
# if already up-to-date tell it as well
# otherwise (connection problems...) apologize

    global pad
    global ScipadVersion_major ScipadVersion_minor

    set webversion [getlatestscipadversioninfofrominternet]

    if {$webversion == -1 ||
        (($ScipadVersion_major eq "") || ($ScipadVersion_minor eq ""))} {
        # running in standalone mode with no version numbers set,
        # http package missing, connection problems, unexpected html content,
        # well any issue
        messageboxscipadversioncantcheck
 
    } else {
        # latest version info could be retrieved from the web site

        foreach {webmajor webminor} $webversion {}

        if {($webmajor == $ScipadVersion_major) && ($webminor == $ScipadVersion_minor)} {
            messageboxscipadversionuptodate

        } elseif {(($webmajor == $ScipadVersion_major) && ($webminor > $ScipadVersion_minor)) || \
                  ($webmajor > $ScipadVersion_major)} {
            messageboxscipadversionnewavailable $webmajor $webminor

        } else {
            # should never happen
            messageboxscipadversioninconsistent

        }
    }
}

proc getlatestscipadversioninfofrominternet {} {
# find out what is the latest version of Scipad available on the web
# and return the latest version numbers in a list {$major $minor}
# if there is any issue in retrieving the version info through the
# web then return -1 - this includes:
#   - http package missing
#   - no working internet connection
#   - website down
#   - unexpected html content returned
#   - and anything else subject to going wrong
# note: the strings in this proc are not localized since they are
#       here for debug purposes only and will never be shown to
#       the user (since commented!). This proc returns -1 in case
#       of any problem, period.

    global pad httploaded latestscipadversionURL

    if {!$httploaded} {
        return -1
    }

    # fetch the html data at URL $latestscipadversionURL
    if {[catch {
                  # the next line will raise an error if there is no
                  # working Internet connection - this is catched so
                  # as to properly return -1
                  set token [::http::geturl $latestscipadversionURL -timeout 30000]
                  if {[::http::status $token] eq "timeout"} {
                      # this return is catched, and the message is put
                      # in returnresult variable for display in the
                      # messagebox below (when uncommented!, i.e debug
                      # case) - the real result returned by this proc
                      # (just after tk_messageBox) is -1
                      return -code error "Timeout occurred!"
                  }
                  set html  [::http::data $token]
                  ::http::cleanup $token
               } returnresult] != 0} {
    #    tk_messageBox -parent $pad -icon error -title "Communication error" \
                      -message "Error when retrieving information about the latest Scipad\
                                version at SourceForge:\n$returnresult"
        return -1
    } else {
        # no error raised, nothing specific to do, just go on
    }

    # extract version information from the html text
    set extractOK [regexp {http://sourceforge.net/projects/scipad/files/scipad-(\d+).(\d+)} $html => latestversion_major latestversion_minor]

    if {!$extractOK} {
        # probably the html text was different from what was expected
    #    tk_messageBox -parent $pad -icon error -title "Parsing error" \
                      -message "Error when parsing the returned information from SourceForge:\
                                cannot find Scipad version number. The retrieved html text was:\n\
                                $html"
        return -1
    }

    return [list $latestversion_major $latestversion_minor]

}

proc messageboxscipadversioncantcheck {} {
# display the message box informing that new Scipad versions can't be checked
    global pad ScipadprojectatSourceForgeURL
    set tit [mc "Check for updates"]
    set mes [mc "Unable to check availability of a new version."]
    append mes "\n\n"
    append mes [concat [mc "Please visit"] $ScipadprojectatSourceForgeURL ]
    tk_messageBox -message $mes -icon warning -title $tit -parent $pad
}

proc messageboxscipadversionuptodate {} {
   global pad
   set tit [mc "Check for updates"]
   set mes [mc "Your version of Scipad is up-to-date."]
   tk_messageBox -message $mes -icon info -title $tit -parent $pad
}

proc messageboxscipadversionnewavailable {webmajor webminor} {
    global pad ScipadprojectatSourceForgeURL
    global ScipadVersion_major ScipadVersion_minor
    set tit [mc "Check for updates"]
    set mes [mc "A new version of Scipad is available."]
    append mes "\n\n"
    append mes [concat [mc "Your version of Scipad:"] $ScipadVersion_major.$ScipadVersion_minor ]
    append mes "\n\n"
    append mes [concat [mc "Current version is:"] $webmajor.$webminor ]
    append mes "\n\n"
    append mes [concat [mc "Please visit"] $ScipadprojectatSourceForgeURL [mc "to get it."] ]
    tk_messageBox -message $mes -icon info -title $tit -parent $pad
}

proc messageboxscipadversioninconsistent {} {
    global pad
    set tit [mc "Check for updates"]
    set mes [mc "Inconsistent version numbers found."]
    append mes "\n\n"
    append mes [mc "The version from web site is not supposed to be older that your version!"]
    tk_messageBox -message $mes -icon error -title $tit -parent $pad
}
