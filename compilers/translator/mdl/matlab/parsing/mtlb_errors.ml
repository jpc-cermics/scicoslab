(***********************************************************************)
(*                                                                     *)
(*                           Modelica 1.3                              *)
(*                                                                     *)
(*                          Thierry Salset                             *)
(* GPL Copyright 2007 : Thierry Salset  ENPC/CERMICS                   *)
(***********************************************************************)

(* Error report *)

open Format;;
open Location;;

(* Report an error *)

let report_error exn =
  open_box 0;
  begin match exn with
    Mtlb_lexer.Error(err, start, stop) ->
      Location.print std_formatter
        {Location.loc_beg = start; Location.loc_end = stop};
      Mtlb_lexer.report_error std_formatter err
  | Mtlb_syntaxerr.Error err ->
      Mtlb_syntaxerr.report_error err
  | x ->
      close_box(); raise x
  end;
  close_box(); print_newline()
;;

(*
 Local Variables:
  compile-command: "cd ../..; make"
  End:
*)

