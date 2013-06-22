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
let translate_file ppf fname =
  let m_ast = Mtlb_to_ast.read_mtlb_file fname in
  let nsp_ast = m_2_nsp m_ast in
  Mtlb_ast_to_source.pp_nsp ppf nsp_ast;
;;

(* Translating a Matlab string *)
let translate_string s =
  Say.debug (Printf.sprintf "-->translate_string @%s@" s);
  let m_ast = Mtlb_to_ast.read_mtlb_string s in
  let nsp_ast = m_2_nsp m_ast in
  let ppf = Myformat.str_formatter in
  Mtlb_ast_to_source.pp_nsp ppf nsp_ast;
  let res = Myformat.flush_str_formatter () in 
  Say.debug (Printf.sprintf "<--translate_string @%s@" s);
  res
;;

(*
 Local Variables:
  compile-command: "cd ../..; make"
  End:
*)
