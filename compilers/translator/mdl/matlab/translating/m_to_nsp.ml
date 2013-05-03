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

(* $Id: m_to_nsp.mli 5339 2013-05-03 13:31:06Z weis $ *)

(** The procedures to translate MatLab code to Nsp code. *)

let print ppf fname =
  let ib = Scanf.Scanning.from_file fname in
  while not (Scanf.Scanning.end_of_input ib) do
    Scanf.bscanf ib "%s@\n"
      (fun line -> Format.fprintf ppf "%s@." line)
  done
;;
(** Reads a MatLab file, translates it to Msp, then prints
    the translation onto the formatter argument. *)

let translate s = s;;
(** Reads a string that contains a MatLab expression,
    then returns its translation to Msp as a string. *)

(*
 Local Variables:
  compile-command: "cd ../..; make"
  End:
*)
