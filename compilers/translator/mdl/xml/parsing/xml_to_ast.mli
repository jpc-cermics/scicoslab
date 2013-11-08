(***********************************************************************)
(*                                                                     *)
(*                        SciCos compiler                              *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2010 INRIA                                               *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id: xml_to_ast.mli 4947 2011-09-20 21:27:50Z weis $ *)

val read_xml_file : Path.explicit_file_name -> Mdl_ast.simulink_file;;

(*
 Local Variables:
  compile-command: "cd ../..; make"
 End:
*)
