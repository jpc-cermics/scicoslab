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

(* $Id: code_to_scicoslab.mli 5339 2013-05-03 13:31:06Z weis $ *)

(** The procedures to translate MatLab code to Scicoslab code. *)

let print ppf fname =
  let ib = Scanf.Scanning.from_file fname in
  while not (Scanf.Scanning.end_of_input ib) do
    Scanf.bscanf ib "%s@\n"
      (fun line -> Format.fprintf ppf "%s@." line)
  done
;;
(** Reads a MatLab file, translates it to ScicosLab, and prints
    the translation onto the formatter argument. *)

let translate s = s;;
(** Reads a string that contains a MatLab expression and
    returns its translation to ScicosLab as a string. *)

(*
 Local Variables:
  compile-command: "cd ../..; make"
  End:
*)
