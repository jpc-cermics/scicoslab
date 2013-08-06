(***********************************************************************)
(*                                                                     *)
(*                        Caml examples                                *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                        INRIA Rocquencourt                           *)
(*                                                                     *)
(*  Copyright (c) 1994-2011, INRIA                                     *)
(*  All rights reserved.                                               *)
(*                                                                     *)
(*  Distributed under the BSD license.                                 *)
(*                                                                     *)
(***********************************************************************)

(* $Id$ *)

(*
val transl_error : string -> 'a
;;
val unop_list : (string * Mbd_deep_ast.unop) list
;;
val unop_table : (Mbd_ast.operator_name, Mbd_deep_ast.unop) Hashtbl.t
;;
val unop_inv_table : (Mbd_deep_ast.unop, Mbd_ast.operator_name) Hashtbl.t
;;
*)
val unop_of_string : Mbd_ast.operator_name -> Mbd_deep_ast.unop
;;
val string_of_unop : Mbd_deep_ast.unop -> Mbd_ast.operator_name
;;
(*
val binop_list : (string * Mbd_deep_ast.binop) list
;;
val sci_op_list : (string * Mbd_deep_ast.sci_op) list
;;
*)
val is_prefix_binop : Mbd_deep_ast.binop -> bool
;;
(*
val binop_table : (Mbd_ast.operator_name, Mbd_deep_ast.binop) Hashtbl.t
;;
val binop_inv_table : (Mbd_deep_ast.binop, Mbd_ast.operator_name) Hashtbl.t
;;
*)
val binop_of_string : Mbd_ast.operator_name -> Mbd_deep_ast.binop
;;
val string_of_binop : Mbd_deep_ast.binop -> Mbd_ast.operator_name
;;
(*
val ternop_list : (string * Mbd_deep_ast.ternop) list
;;
val ternop_table : (string, Mbd_deep_ast.ternop) Hashtbl.t
;;
val ternop_inv_table : (Mbd_deep_ast.ternop, string) Hashtbl.t
;;
val ternop_of_string : string -> Mbd_deep_ast.ternop
;;
val string_of_ternop : Mbd_deep_ast.ternop -> string
;;
*)
(*
val quaternop_list : (string * Mbd_deep_ast.quaternop) list
;;
val quaternop_table : (string, Mbd_deep_ast.quaternop) Hashtbl.t
;;
val quaternop_inv_table : (Mbd_deep_ast.quaternop, string) Hashtbl.t
;;
val quaternop_of_string : string -> Mbd_deep_ast.quaternop
;;
val string_of_quaternop : Mbd_deep_ast.quaternop -> string
;;
*)
(*
val sci_op_table : (string, Mbd_deep_ast.sci_op) Hashtbl.t
;;
val sci_op_inv_table : (Mbd_deep_ast.sci_op, string) Hashtbl.t
;;
val sci_op_of_string : string -> Mbd_deep_ast.sci_op
;;
val string_of_sci_op : Mbd_deep_ast.sci_op -> string
;;
*)
(*
val transl_prefix_op : Mbd_ast.operator_name -> Mbd_deep_ast.unop
;;
val transl_infix_op : Mbd_ast.operator_name -> Mbd_deep_ast.binop
;;
val mk_uminus : string -> string
;;
val make_paren : Mbd_deep_ast.expression -> Mbd_deep_ast.expression
;;
val ( + ) :
  Mbd_deep_ast.expression ->
  Mbd_deep_ast.expression -> Mbd_deep_ast.expression
;;
val ( - ) :
  Mbd_deep_ast.expression ->
  Mbd_deep_ast.expression -> Mbd_deep_ast.expression
;;
val ( * ) :
  Mbd_deep_ast.expression ->
  Mbd_deep_ast.expression -> Mbd_deep_ast.expression
;;
val ( / ) :
  Mbd_deep_ast.expression ->
  Mbd_deep_ast.expression -> Mbd_deep_ast.expression
;;
val ( ^ ) :
  Mbd_deep_ast.expression ->
  Mbd_deep_ast.expression -> Mbd_deep_ast.expression
;;
val sqrt : Mbd_deep_ast.expression -> Mbd_deep_ast.expression
;;
val square : Mbd_deep_ast.expression -> Mbd_deep_ast.expression
;;
val int_part : Mbd_deep_ast.expression -> Mbd_deep_ast.expression
;;
val size : Mbd_deep_ast.expression -> Mbd_deep_ast.expression
;;
val transl_variable : string -> string
;;
val transl_parameter : string -> int
;;
type size_side =
    Pleft of int
  | Pright of int
  | Pboth of int
  | Vleft of string
  | Vright of string
  | Vboth of string
  | Aboth of Mbd_deep_ast.expression
  | Aright of Mbd_deep_ast.expression
  | Aleft of Mbd_deep_ast.expression
  | Snone of string
;;
val transl_size_op : size_side -> Mbd_deep_ast.unop
;;
val ident_of_size_side : size_side -> Mbd_deep_ast.expression
;;
val check_out_of_range : size_side -> Mbd_ast.expression -> unit
;;
val transl : size_side -> Mbd_ast.expression -> Mbd_deep_ast.expression
;;
*)

val translate : Mbd_ast.expression -> Mbd_deep_ast.expression;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
