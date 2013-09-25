(***********************************************************************)
(*                                                                     *)
(*                           Matlab Parser                             *)
(*                                                                     *)
(*          J.Ph Chancelier, Enpc/Cermics                              *)
(*                                                                     *)
(*  Copyright 2012-2013,                                               *)
(*  Ecole Nationale des ponts et chaussées                             *)
(*  All rights reserved.                                               *)
(*                                                                     *)
(*  This file is distributed under the terms of the BSD License.       *)
(*                                                                     *)
(***********************************************************************)

(* Translating Matlab ast to Nsp ast *)

let m_2_nsp m_ast = m_ast;;

(* Translating a Matlab file *)
let translate_file ppf efname =
  let m_ast = Mtlb_to_ast.read_mtlb_file efname in
  let nsp_ast = m_2_nsp m_ast in
  Mtlb_ppf.matlab_printer Mtlb_ast_to_source.pp_mtlb_ast ppf nsp_ast;
;;

(* Translating a Matlab string *)
let translate_expression s =
  Say.debug (Printf.sprintf "--> translate_expression @%s@" s);
  let m_ast = Mtlb_to_ast.read_mtlb_string s in
  let nsp_ast = m_2_nsp m_ast in
  let res =
    Mtlb_ppf.single_line_sprinter Mtlb_ast_to_source.pp_mtlb_ast nsp_ast in
  Say.debug (Printf.sprintf "<-- translate_expression @%s@" res);
  res
;;

let translate_script s =
  Say.debug (Printf.sprintf "--> translate_script @%s@" s);
  let m_ast = Mtlb_to_ast.read_mtlb_string s in
  let nsp_ast = m_2_nsp m_ast in
  let res =
    Mtlb_ppf.matlab_sprinter Mtlb_ast_to_source.pp_mtlb_ast nsp_ast in
  Say.debug (Printf.sprintf "<-- translate_script @%s@" res);
  res
;;

(*
 Local Variables:
  compile-command: "cd ../..; make"
  End:
*)
