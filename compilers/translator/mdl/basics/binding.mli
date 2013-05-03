(***********************************************************************)
(*                                                                     *)
(*                        SciCos compiler                              *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2009 INRIA                                               *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id: mdl_basics.mli 5339 2013-05-03 13:31:06Z weis $ *)

open Ident;;

type 'a ident_binding = {
  bound_ident : ident;
  bound_value : 'a;
}

and 'a ident_bindings = ('a ident_binding) list

and 'a ident_binding_table = (ident, 'a ident_binding) Hash_table.t
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
