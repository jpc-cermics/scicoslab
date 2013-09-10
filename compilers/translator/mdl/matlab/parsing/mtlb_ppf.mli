(***********************************************************************)
(*                                                                     *)
(*                           Matlab Parser                             *)
(*                                                                     *)
(*          J.Ph Chancelier, Enpc/Cermics                              *)
(*                                                                     *)
(*  Copyright 2012-2013,                                               *)
(*  Ecole Nationale des ponts et chaussées                             *)
(*  All rights reserved.                                               *)
(*                                                                     *)
(*  This file is distributed under the terms of the BSD License.       *)
(*                                                                     *)
(***********************************************************************)

(* $Id$ *)

val matlab_printer : 'a Format_printer.printer -> 'a Format_printer.printer
;;
(** A printer transformer: turn a printer (a function with type
  [Format.formatter -> 'a -> unit]) into a matlab end of line aware printer.

  The resulting printer uses semantic tags to handle end of lines: tag [m]
  delimits a formatting area where end of lines are written the matlab way as
  [" ...\n"]; tag [n] delimits a formatting area where end of lines are
  treated the regular way as a simple ["\n"].
  Semantics tags [m] and [n] must be properly delimited with usual module
  [Format] semantics tag markers: open tag [m] (resp. tag [n]) using opening
  marker ["@{<m>"] (resp. marker ["@{<n>"]) and close tags using the closing
  marker ["@}"].
  Areas delimited with tags [m] and [n] could be nested.
  For simplicity, the empty tag is equivalent to tag [m], hence an area
  simply delimited between ["@{"] and ["@}"] will treat end of lines the
  matlab way.
*)

val matlab_sprinter : 'a Format_printer.printer -> 'a -> string
;;
(** A printer transformer: turn a printer into a printer to string that is
  matlab end of line aware. *)

val single_line_sprinter : 'a Format_printer.printer -> 'a -> string
;;
(** A printer transformer: turn a printer into a printer to
  string that prints all its material on a single line. *)

(*
 Local Variables:
  compile-command: "cd ../..; make"
  End:
*)
