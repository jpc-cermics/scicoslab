(***********************************************************************)
(*                                                                     *)
(*                        SciCos compiler                              *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2013 INRIA                                               *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id: mtlb_ppf.mli 5579 2013-06-25 14:46:20Z weis $ *)

open Format;;

val matlab_print :
  (Format.formatter -> 'a -> 'b) -> Format.formatter -> 'a -> unit
;;
(** Turn out a printer (or [Format.formatter] function) to a matlab end of
  line aware printer.
  The resulting printer uses semantic tags to handle end of lines: tag [m]
  delimits a formatting area where end of lines are written the matlab way as
  [" ...\n"]; tag [n] delimits a formatting area where end of lines are
  treated the regular way as a simple ["\n"].
  Semantics tags [m] and [n] must be properly delimited with usual module
  [Format] semantics tag markers: open tag [m] (resp. tag [n]) using opening
  marker ["@{<m>"] (resp. marker ["@{<n>"]) and close tags using the closing
  marker ["@}"].
  Areas delimited with tags [m] and [n] could be nested.
  For simplicity, the empty tag is equivalent to tag [m].
*)

val matlab_sprint : (Format.formatter -> 'a -> 'b) -> 'a -> string
;;
(** Same as above for string printers: turn out a printer (or
  [Format.formatter] function) to a matlab end of line aware printer. *)

(*
 Local Variables:
  compile-command: "cd ../..; make"
  End:
*)
