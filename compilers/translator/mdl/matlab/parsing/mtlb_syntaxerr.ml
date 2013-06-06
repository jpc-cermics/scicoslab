(***********************************************************************)
(*                                                                     *)
(*                           Modelica 1.3                              *)
(*                                                                     *)
(* GPL Copyright 2007 : Thierry Salset  ENPC/CERMICS                   *)
(***********************************************************************)

(* Auxiliary type for reporting syntax errors *)

type error =
  | Unclosed of Mtlb_location.t * string * Mtlb_location.t * string
  | Other of Mtlb_location.t
;;

exception Error of error;;
exception Escape_error;;

let report_error = function
  | Unclosed(opening_loc, opening, closing_loc, closing) ->
    Format.eprintf
      "@[<v>\
       %a@ \
       Syntax error: '%s' expected@ \
       %a@ \
       This '%s' might be unmatched@ \
       @]"
      Mtlb_location.print closing_loc closing
      Mtlb_location.print opening_loc opening
  | Other loc ->
    Format.eprintf
      "@[<v>\
       %a@ \
       Syntax error@ \
       @]"
      Mtlb_location.print loc
;;

(*
 Local Variables:
  compile-command: "cd ../..; make"
  End:
*)
