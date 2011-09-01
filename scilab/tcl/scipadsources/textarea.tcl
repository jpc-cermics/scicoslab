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

proc gettextareacur {} {
    global textareacur
    return $textareacur
}

proc settextareacur {val} {
    global textareacur
    set textareacur $val
}

# nondefOpts - return a list of options with values 
#              that are different than the default value.
#
# ARGUMENTS:
#	widget	the widget whose options are to be constructed
#
# RETURN VALUE:
#	a list with option/value pairs
#
# NOTES
#	The configure message to a widget returns either an option
#	description:
#		{argvName dbName dbClass defValue curValue}
#	or a synonym description:
#		{argvName dbName}
#
proc nondefOpts {widget} {
    set options {}
    foreach i [$widget configure] {
        if {[llength $i] != 2} {
            set optname [lindex $i 0]
            set defval [lindex $i 3]
            set curval [lindex $i 4]
            #if [string compare $defval $curval] {
                lappend options $optname $curval
                #}
        }
    }
    return $options
}

# dupWidget - make a copy of a widget.
#
# ARGUMENTS:
#	widget	the widget to be duplicated
#	name	the name for the new widget
#
# RETURN VALUE:
#	a new widget
#
proc dupWidgetOption {widget name} {
    return [eval  \
           "[string tolower [winfo class $widget]] $name [nondefOpts $widget]"]
}

proc TextStyles {t} {
    global colorpref
    foreach c1 $colorpref {global $c1}
    global actbptextFont
    global linenumbersmargins
    global pad listoffile

    set REPLACEDTEXTCOLOR $FOUNDTEXTCOLOR
    set FAKESELCOLOR $SELCOLOR

    $t configure -foreground $FGCOLOR -insertbackground $CURCOLOR \
                 -selectbackground $SELCOLOR -selectforeground [blackorwhite $SELCOLOR]

    # if $t shows a binary file, set to disabled textarea so that no modification can happen
    if {$listoffile("$t",binary)} {
        set contrastingcolor [blackorwhite $BGCOLOR]
        $t configure -state disabled \
                     -background [shade $BGCOLOR $contrastingcolor 0.1]
    } else {
        $t configure -state normal \
                     -background $BGCOLOR
    }

    $t tag configure parenthesis -foreground $PARCOLOR
    $t tag configure bracket -foreground $BRAKCOLOR
    $t tag configure brace -foreground $BRACCOLOR
    $t tag configure punct -foreground $PUNCOLOR
    $t tag configure intfun -foreground $INTFCOLOR
    $t tag configure command -foreground $COMMCOLOR
    $t tag configure libfun -foreground $LFUNCOLOR
    $t tag configure userfun -foreground $USERFUNCOLOR
    $t tag configure uservar -foreground $USERVARCOLOR
    $t tag configure scicos -foreground $SCICCOLOR
    $t tag configure predef -foreground $PDEFCOLOR
    $t tag configure operator -foreground $OPCOLOR
    $t tag configure textquoted -foreground $QTXTCOLOR
    $t tag configure rem2 -foreground $REMCOLOR
    $t tag configure xmltag -foreground $XMLCOLOR
    $t tag configure number -foreground $NUMCOLOR

    tagconfigurebreakpointbackground_textarea $t
    $t tag configure activebreakpoint -background $BREAKPOINTCOLOR
    $t tag configure activebreakpoint -font $actbptextFont \
        -relief raised -borderwidth 2

    $t tag configure foundtext -background $FOUNDTEXTCOLOR
    $t tag configure replacedtext -background $REPLACEDTEXTCOLOR
    $t tag configure fakeselection -background $FAKESELCOLOR

    taglowerbreakpoint $t activebreakpoint
    $t tag raise sel activebreakpoint

    $t tag configure Modelica_punct       -foreground $MODELICAPUNCOLOR
    $t tag configure Modelica_parenthesis -foreground $MODELICAPARCOLOR
    $t tag configure Modelica_bracket     -foreground $MODELICABRAKCOLOR
    $t tag configure Modelica_brace       -foreground $MODELICABRACCOLOR
    $t tag configure Modelica_operator    -foreground $MODELICAOPCOLOR
    $t tag configure Modelica_number      -foreground $MODELICANUMBERCOLOR
    $t tag configure Modelica_keyword     -foreground $MODELICAKEYWORDCOLOR
    $t tag configure Modelica_introp      -foreground $MODELICAINTROPCOLOR
    $t tag configure Modelica_string      -foreground $MODELICASTRINGCOLOR
    $t tag configure Modelica_comment     -foreground $MODELICACOMMENTCOLOR

    if {$linenumbersmargins != "hide" && [isdisplayed $t]} {
        set tapwfr [getpaneframename $t]
        $tapwfr.margin configure -background $BGLNMARGCOLOR -foreground $FGLNMARGCOLOR
    }

    $t tag bind uservar <Enter> "update_bubble_uservar enter %W \[winfo pointerxy $pad\] $t"
    $t tag bind uservar <Leave> "update_bubble_uservar leave %W \[winfo pointerxy $pad\] $t"

    # bindings for showing the matching parenthesis when hoovering the mouse over them
    # the <Motion> event is needed to trigger highlighting of adjacent characters, e.g. (((abcde)))
    $t tag bind parenthesis <Enter>  "show_matching_char_at_mouse enter $t"
    $t tag bind parenthesis <Motion> "show_matching_char_at_mouse leave $t; \
                                      show_matching_char_at_mouse enter $t"
    $t tag bind parenthesis <Leave>  "show_matching_char_at_mouse leave $t"
    $t tag bind bracket     <Enter>  "show_matching_char_at_mouse enter $t"
    $t tag bind bracket     <Motion> "show_matching_char_at_mouse leave $t; \
                                      show_matching_char_at_mouse enter $t"
    $t tag bind bracket     <Leave>  "show_matching_char_at_mouse leave $t"
    $t tag bind brace       <Enter>  "show_matching_char_at_mouse enter $t"
    $t tag bind brace       <Motion> "show_matching_char_at_mouse leave $t; \
                                      show_matching_char_at_mouse enter $t"
    $t tag bind brace       <Leave>  "show_matching_char_at_mouse leave $t"
    $t tag bind Modelica_parenthesis <Enter>  "show_matching_char_at_mouse enter $t"
    $t tag bind Modelica_parenthesis <Motion> "show_matching_char_at_mouse leave $t; \
                                               show_matching_char_at_mouse enter $t"
    $t tag bind Modelica_parenthesis <Leave>  "show_matching_char_at_mouse leave $t"
    $t tag bind Modelica_bracket     <Enter>  "show_matching_char_at_mouse enter $t"
    $t tag bind Modelica_bracket     <Motion> "show_matching_char_at_mouse leave $t; \
                                               show_matching_char_at_mouse enter $t"
    $t tag bind Modelica_bracket     <Leave>  "show_matching_char_at_mouse leave $t"
    $t tag bind Modelica_brace       <Enter>  "show_matching_char_at_mouse enter $t"
    $t tag bind Modelica_brace       <Motion> "show_matching_char_at_mouse leave $t; \
                                               show_matching_char_at_mouse enter $t"
    $t tag bind Modelica_brace       <Leave>  "show_matching_char_at_mouse leave $t"
}

proc setwingeom {wintoset} {
# set $wintoset toplevel position such that the window is centered both
# horizontally and vertically in the screen
# the window is also set to be of fixed size (i.e. non resizable)
# note: this proc must obviously be called after the content of $wintoset
# has been created
    global pad
    wm resizable $wintoset 0 0
    set myx [expr {([winfo screenwidth  $pad]/2) - \
                ([winfo reqwidth  $wintoset]/2)}]
    set myy [expr {([winfo screenheight $pad]/2) - \
                ([winfo reqheight $wintoset]/2)}]
    if {$myx >= 0 && $myy >=0} {
        wm geometry $wintoset +$myx+$myy
    } else {
        # the window to center has at least one of its dimensions larger
        # than the screen
        # positioning will not work correctly on all wm, therefore
        # abort and let the window manager plase the window
        # even if it will not be centred
    }
}

proc getwindowsmenusortedlistofta {talist} {
# $talist is a flat list of textareas
# this proc returns a list of elements, each element being itself a list of
# three elements: {textarea displayedname modifiedtime}
# the point is that the output list is sorted according to the option
# selected for sorting the Windows menu

    global windowsmenusorting listoffile

    set li [list ]
    foreach ta $talist {
        if {$listoffile("$ta",thetime) == "0"} {
            # a new unsaved file has thetime = 0
            # change it to a large value (around year 2034)
            # this saves from computing the max
            # note: 2000000000 works in lsort, but not 3000000000
            # there must be some internal limit wrt numbers coding
            # (probably 31 bits + sign ; 2^31 = 2147483648)
            set thetime "2000000000"
        } else {
            set thetime $listoffile("$ta",thetime)
        }
        lappend li [list $ta $listoffile("$ta",displayedname) $thetime]
    }
    switch -- $windowsmenusorting {
        openorder {
            # nothing to do, switching order is already OK
        }
        alphabeticorder {
            set li [lsort -dictionary -index 1 $li]
        }
        MRUorder {
            set li [lsort -decreasing -integer -index 2 $li]
        }
        default {
            # can't happen in principle
            tk_messageBox -message "Unexpected sort scheme in proc getwindowsmenusortedlistofta ($windowsmenusorting): please report"
        }
    }
    return $li
}

proc highlighttextarea {textarea} {
# Set the visual hint such that $textarea can be recognized as being the
# active buffer
    global pad
    foreach pw [getlistofpw] {
        foreach pa [$pw panes] {
            $pa configure -background gray
        }
    }
    if {[isdisplayed $textarea]} {
# <TODO> must fix bug 2648 - 06/05/08: Think it's fixed, but let's see in the future...
#        there seems to be a race condition here. [isdisplayed $textarea] returns true,
#        i.e [getpaneframename $textarea] does return something different from "none"
#        but nevertheless the subsequent call to the same [getpaneframename $textarea]
#        just below returns "none" !!!
#        07/10/09: Further fixed possible race conditions due to binding triggering
#        on <ButtonRelease-1>
        [getpaneframename $textarea] configure -background black
    } else {
        # should never happen because highlighttextarea is supposed
        # to be called only with a currently visible textarea argument
        # however, at least one case is still not solved that will trigger
        # the "invalid command name "none"" bug, but I couldn't reproduce
        # yet: it has to do with clicking Button-1 in Scipad while a dnd is
        # processed - Detailed error message is:
        #
        # invalid command name "none"
        # invalid command name "none"
        #     while executing
        # "[getpaneframename $textarea] configure -background black"
        #     (procedure "highlighttextarea" line 10)
        #     invoked from within
        # "highlighttextarea $textarea"
        #     (procedure "focustextarea" line 19)
        #     invoked from within
        # "focustextarea .scipad.new4 "
        #     invoked from within
        # "if {$dndinitiated == "true"} {  set dndinitiated "false" ;  } else {  if {[info exists listoffile(".scipad.new4",fullname)]} {  focustextarea .scipad....}}"
        #     (command bound to event)
        #
        tk_messageBox -message "Unexpected condition triggered in proc highlighttextarea for $textarea. Clicking OK in this dialog will display the full error message. Please report and detail precisely what you were doing when this happened."
        # trigger the error
        [getpaneframename $textarea] configure -background black
    }
}

proc togglewordwrap {} {
    global wordWrap listoftextarea
    foreach ta $listoftextarea {
        $ta configure -wrap $wordWrap
    }
    if {$wordWrap != "none"} {        
        # remove x scrollbars
        foreach ta $listoftextarea {
            if {[isdisplayed $ta]} {
                set tapwfr [getpaneframename $ta]
                pack forget $tapwfr.xscroll
                destroy $tapwfr.xscroll
                pack forget $tapwfr.bottom
                destroy $tapwfr.bottom
            }
        }
    } else {
        # display x scrollbars
        foreach ta $listoftextarea {
            if {[isdisplayed $ta]} {
                set tapwfr [getpaneframename $ta]
                frame $tapwfr.bottom
                pack $tapwfr.bottom -side bottom -expand 0 -fill both
                scrollbar $tapwfr.xscroll -command "$ta xview" \
                    -takefocus 0 -orient horizontal
                pack $tapwfr.xscroll -in $tapwfr.bottom -side bottom \
                    -expand 1 -fill x
            }
        }
    }
}

proc intmiddleind {ta low high} {
# return the index in $ta corresponding to the beginning of
# line having index int(($low + $high)/2) in textarea $ta
    # no validity check for $low and $high: speed is more important
    scan $low  "%d." lowl
    scan $high "%d." highl
    set midl [expr {int(($lowl + $highl) / 2)}]
    set mid [$ta index "$midl.0"]
    return $mid
}
