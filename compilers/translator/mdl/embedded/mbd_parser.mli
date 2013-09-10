(***********************************************************************)
(*                                                                     *)
(*                           Simport                                   *)
(*                                                                     *)
(*          Pierre Weis, INRIA Rocquencourt                            *)
(*                                                                     *)
(*  Copyright 2010-2013,                                               *)
(*  Institut National de Recherche en Informatique et en Automatique.  *)
(*  All rights reserved.                                               *)
(*                                                                     *)
(*  This file is distributed under the terms of the BSD License.       *)
(*                                                                     *)
(***********************************************************************)
type token =
  | EOF
  | END
  | IDENT of (string)
  | PARAM of (string)
  | UPARAM
  | DOT_OP of (string)
  | FLOAT of (string)
  | STRING of (string)
  | BANG_OP of (string)
  | HAT_OP of (string)
  | STAR_OP of (string)
  | SLASH_OP of (string)
  | PLUS_OP of (string)
  | DASH_OP of (string)
  | LT_OP of (string)
  | GT_OP of (string)
  | EQ_OP of (string)
  | NE_OP of (string)
  | BAR_BAR_OP of (string)
  | AMPER_AMPER_OP of (string)
  | COMMA
  | LPAREN
  | RPAREN
  | LBRACKET
  | RBRACKET
  | DOT

val expr :
  (Lexing.lexbuf  -> token) -> Lexing.lexbuf -> Mbd_ast.expression
