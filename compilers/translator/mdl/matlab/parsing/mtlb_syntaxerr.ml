(***********************************************************************)
(*                                                                     *)
(*                           Modelica 1.3                              *)
(*                                                                     *)
(* GPL Copyright 2007 : Thierry Salset  ENPC/CERMICS                   *)
(***********************************************************************)

(* Auxiliary type for reporting syntax errors *)

open Format;;

type error =
    Unclosed of Location.t * string * Location.t * string
  | Other of Location.t

exception Error of error
exception Escape_error

let report_error = function
    Unclosed(opening_loc, opening, closing_loc, closing) ->
      if String.length "xxx" = 0
      then begin
        print_string "Syntax error: '";
        print_string closing;
        print_string "' expected, the highlighted '";
        print_string opening;
        print_string "' might be unmatched"
      end else begin
        Location.print Format.std_formatter closing_loc;
        print_string "Syntax error: '";
        print_string closing;
        print_string "' expected"; force_newline();
        Location.print Format.std_formatter opening_loc;
        print_string "This '";
        print_string opening;
        print_string "' might be unmatched"
      end
  | Other loc ->
      Location.print Format.std_formatter loc;
      print_string "Syntax error"


(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
