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

(* $Id$ *)

(* The management of the definitional environment for the translation of a
   system.
   It must comprise all the stuff necessary to inherit and translate:
   - the defaults sections got from the beginning of the system definition,
   - the interface table defining available builtin blocks and the various
   type constraints or range constraints of their parameters.
*)

open Mdl_basics;;
open Mdl_deep_ast;;
open Mdl_basics_explicit_ast;;
open Mdl_basics_to_explicit_ast;;
open Mdl_interface_explicit_ast;;
open Mdl_implementation_explicit_ast;;
open Mdl_explicit_ast;;

let binding_table_of_list bindings =
  let len = List.length bindings in
  let tbl = Hashtbl.create len in
  let enter_binding bdg =
    let {bound_ident = id; bound_value = _v; } = bdg in
    if Hashtbl.mem tbl id then
      Warnings.warning
        (Printf.sprintf
           "binding_table_of_list: duplicate binding for identifier %s" id);
    Hashtbl.add tbl id bdg in
  List.iter enter_binding bindings;
  tbl
;;

type translation_env = {
  te_block_property_defaults : explicit_binding_table;
  te_block_parameter_defaults : explicit_binding_table;
  te_interface : Mdl_interface_explicit_ast.explicit_interface_table;
}
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
