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
  let m_ast = parse_file fname in
  let nsp_ast = m_2_nsp m_ast in
  pp_nsp ppf nsp_ast;
;;

(* Translating a Matlab string *)
let translate_string s =
  let m_ast = parse_string s in
  let nsp_ast = m_2_nsp m_ast in
  let ppf = Format.str_formatter in
  pp_nsp ppf nsp_ast;
  Format.flush_str_formatter ()
;;

(*
 Local Variables:
  compile-command: "cd ../..; make"
  End:
*)
