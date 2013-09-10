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

open Parsing;;
let _ = parse_error;;
# 2 "embedded/mbd_parser.mly"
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

(* $Id$ *)

open Mbd_ast;;

let mk_infix_application e1 op e2 = E_binary (op, e1, e2);;

let mk_unary_application op e1 = E_unary (op, e1);;

# 54 "embedded/mbd_parser.ml"
let yytransl_const = [|
    0 (* EOF *);
  257 (* END *);
  260 (* UPARAM *);
  276 (* COMMA *);
  277 (* LPAREN *);
  278 (* RPAREN *);
  279 (* LBRACKET *);
  280 (* RBRACKET *);
  281 (* DOT *);
    0|]

let yytransl_block = [|
  258 (* IDENT *);
  259 (* PARAM *);
  261 (* DOT_OP *);
  262 (* FLOAT *);
  263 (* STRING *);
  264 (* BANG_OP *);
  265 (* HAT_OP *);
  266 (* STAR_OP *);
  267 (* SLASH_OP *);
  268 (* PLUS_OP *);
  269 (* DASH_OP *);
  270 (* LT_OP *);
  271 (* GT_OP *);
  272 (* EQ_OP *);
  273 (* NE_OP *);
  274 (* BAR_BAR_OP *);
  275 (* AMPER_AMPER_OP *);
    0|]

let yylhs = "\255\255\
\001\000\001\000\001\000\001\000\001\000\001\000\001\000\001\000\
\001\000\001\000\001\000\001\000\001\000\001\000\001\000\001\000\
\001\000\001\000\001\000\001\000\001\000\001\000\001\000\001\000\
\003\000\002\000\002\000\004\000\004\000\000\000"

let yylen = "\002\000\
\001\000\001\000\001\000\004\000\004\000\001\000\001\000\004\000\
\003\000\003\000\003\000\003\000\003\000\003\000\003\000\003\000\
\003\000\003\000\003\000\003\000\002\000\002\000\002\000\003\000\
\001\000\000\000\001\000\001\000\003\000\002\000"

let yydefred = "\000\000\
\000\000\000\000\003\000\007\000\000\000\001\000\002\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\024\000\025\000\020\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\027\000\004\000\005\000\000\000\008\000\029\000"

let yydgoto = "\002\000\
\048\000\049\000\036\000\050\000"

let yysindex = "\003\000\
\049\255\000\000\000\000\000\000\249\254\000\000\000\000\049\255\
\049\255\049\255\049\255\177\255\049\255\049\255\240\254\240\254\
\240\254\072\255\009\255\049\255\049\255\049\255\049\255\049\255\
\049\255\049\255\049\255\049\255\049\255\049\255\049\255\101\255\
\026\255\000\000\000\000\000\000\250\254\253\254\253\254\058\255\
\058\255\192\255\192\255\145\255\145\255\177\255\125\255\160\255\
\008\255\000\000\000\000\000\000\049\255\000\000\000\000"

let yyrindex = "\000\000\
\000\000\000\000\000\000\000\000\001\000\000\000\000\000\000\000\
\000\000\000\000\000\000\032\000\000\000\000\000\017\000\033\000\
\049\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\012\255\000\000\
\000\000\000\000\000\000\000\000\065\000\080\000\095\000\108\000\
\121\000\132\000\143\000\152\000\161\000\167\000\164\000\024\255\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

let yygindex = "\000\000\
\255\255\000\000\000\000\251\255"

let yytablesize = 447
let yytable = "\012\000\
\006\000\019\000\020\000\001\000\031\000\020\000\015\000\016\000\
\017\000\018\000\035\000\032\000\033\000\013\000\031\000\014\000\
\023\000\031\000\037\000\038\000\039\000\040\000\041\000\042\000\
\043\000\044\000\045\000\046\000\047\000\054\000\019\000\030\000\
\022\000\026\000\020\000\021\000\022\000\023\000\024\000\025\000\
\026\000\027\000\028\000\029\000\030\000\028\000\031\000\055\000\
\021\000\052\000\003\000\004\000\005\000\000\000\006\000\007\000\
\008\000\000\000\000\000\000\000\009\000\010\000\019\000\000\000\
\019\000\000\000\020\000\021\000\022\000\011\000\000\000\000\000\
\000\000\000\000\000\000\000\000\019\000\000\000\031\000\017\000\
\020\000\021\000\022\000\023\000\024\000\025\000\026\000\027\000\
\028\000\029\000\030\000\000\000\031\000\034\000\018\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\019\000\000\000\015\000\000\000\020\000\021\000\022\000\
\023\000\024\000\025\000\026\000\027\000\028\000\029\000\030\000\
\016\000\031\000\051\000\000\000\000\000\000\000\000\000\000\000\
\000\000\019\000\000\000\012\000\000\000\020\000\021\000\022\000\
\023\000\024\000\025\000\026\000\027\000\028\000\013\000\030\000\
\000\000\031\000\000\000\000\000\000\000\019\000\000\000\011\000\
\000\000\020\000\021\000\022\000\023\000\024\000\025\000\026\000\
\014\000\000\000\000\000\010\000\019\000\031\000\009\000\000\000\
\020\000\021\000\022\000\023\000\024\000\025\000\026\000\027\000\
\028\000\029\000\030\000\053\000\031\000\019\000\000\000\000\000\
\000\000\020\000\021\000\022\000\023\000\024\000\025\000\026\000\
\027\000\028\000\029\000\030\000\019\000\031\000\000\000\000\000\
\020\000\021\000\022\000\023\000\024\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\031\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\006\000\000\000\000\000\
\000\000\006\000\006\000\006\000\006\000\006\000\006\000\006\000\
\006\000\006\000\006\000\006\000\006\000\023\000\006\000\000\000\
\006\000\023\000\023\000\023\000\023\000\023\000\023\000\023\000\
\023\000\023\000\023\000\023\000\023\000\022\000\023\000\000\000\
\023\000\022\000\022\000\022\000\022\000\022\000\022\000\022\000\
\022\000\022\000\022\000\022\000\022\000\021\000\022\000\000\000\
\022\000\021\000\021\000\021\000\021\000\021\000\021\000\021\000\
\021\000\021\000\021\000\021\000\021\000\019\000\021\000\000\000\
\021\000\000\000\019\000\019\000\019\000\019\000\019\000\019\000\
\019\000\019\000\019\000\019\000\019\000\000\000\019\000\000\000\
\019\000\017\000\017\000\017\000\017\000\017\000\017\000\017\000\
\017\000\017\000\017\000\017\000\000\000\017\000\000\000\017\000\
\018\000\018\000\018\000\018\000\018\000\018\000\018\000\018\000\
\018\000\018\000\018\000\000\000\018\000\000\000\018\000\015\000\
\015\000\015\000\015\000\015\000\015\000\015\000\015\000\015\000\
\000\000\015\000\000\000\015\000\016\000\016\000\016\000\016\000\
\016\000\016\000\016\000\016\000\016\000\000\000\016\000\000\000\
\016\000\012\000\012\000\012\000\012\000\012\000\012\000\012\000\
\000\000\012\000\000\000\012\000\013\000\013\000\013\000\013\000\
\013\000\013\000\013\000\000\000\013\000\000\000\013\000\011\000\
\011\000\011\000\011\000\011\000\000\000\011\000\000\000\011\000\
\014\000\014\000\014\000\014\000\014\000\010\000\014\000\010\000\
\014\000\010\000\009\000\010\000\009\000\000\000\009\000"

let yycheck = "\001\000\
\000\000\005\001\009\001\001\000\021\001\009\001\008\000\009\000\
\010\000\011\000\002\001\013\000\014\000\021\001\021\001\023\001\
\000\000\021\001\020\000\021\000\022\000\023\000\024\000\025\000\
\026\000\027\000\028\000\029\000\030\000\022\001\005\001\000\000\
\000\000\022\001\009\001\010\001\011\001\012\001\013\001\014\001\
\015\001\016\001\017\001\018\001\019\001\022\001\021\001\053\000\
\000\000\024\001\002\001\003\001\004\001\255\255\006\001\007\001\
\008\001\255\255\255\255\255\255\012\001\013\001\005\001\255\255\
\000\000\255\255\009\001\010\001\011\001\021\001\255\255\255\255\
\255\255\255\255\255\255\255\255\005\001\255\255\021\001\000\000\
\009\001\010\001\011\001\012\001\013\001\014\001\015\001\016\001\
\017\001\018\001\019\001\255\255\021\001\022\001\000\000\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\005\001\255\255\000\000\255\255\009\001\010\001\011\001\
\012\001\013\001\014\001\015\001\016\001\017\001\018\001\019\001\
\000\000\021\001\022\001\255\255\255\255\255\255\255\255\255\255\
\255\255\005\001\255\255\000\000\255\255\009\001\010\001\011\001\
\012\001\013\001\014\001\015\001\016\001\017\001\000\000\019\001\
\255\255\021\001\255\255\255\255\255\255\005\001\255\255\000\000\
\255\255\009\001\010\001\011\001\012\001\013\001\014\001\015\001\
\000\000\255\255\255\255\000\000\005\001\021\001\000\000\255\255\
\009\001\010\001\011\001\012\001\013\001\014\001\015\001\016\001\
\017\001\018\001\019\001\020\001\021\001\005\001\255\255\255\255\
\255\255\009\001\010\001\011\001\012\001\013\001\014\001\015\001\
\016\001\017\001\018\001\019\001\005\001\021\001\255\255\255\255\
\009\001\010\001\011\001\012\001\013\001\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\021\001\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\005\001\255\255\255\255\
\255\255\009\001\010\001\011\001\012\001\013\001\014\001\015\001\
\016\001\017\001\018\001\019\001\020\001\005\001\022\001\255\255\
\024\001\009\001\010\001\011\001\012\001\013\001\014\001\015\001\
\016\001\017\001\018\001\019\001\020\001\005\001\022\001\255\255\
\024\001\009\001\010\001\011\001\012\001\013\001\014\001\015\001\
\016\001\017\001\018\001\019\001\020\001\005\001\022\001\255\255\
\024\001\009\001\010\001\011\001\012\001\013\001\014\001\015\001\
\016\001\017\001\018\001\019\001\020\001\005\001\022\001\255\255\
\024\001\255\255\010\001\011\001\012\001\013\001\014\001\015\001\
\016\001\017\001\018\001\019\001\020\001\255\255\022\001\255\255\
\024\001\010\001\011\001\012\001\013\001\014\001\015\001\016\001\
\017\001\018\001\019\001\020\001\255\255\022\001\255\255\024\001\
\010\001\011\001\012\001\013\001\014\001\015\001\016\001\017\001\
\018\001\019\001\020\001\255\255\022\001\255\255\024\001\012\001\
\013\001\014\001\015\001\016\001\017\001\018\001\019\001\020\001\
\255\255\022\001\255\255\024\001\012\001\013\001\014\001\015\001\
\016\001\017\001\018\001\019\001\020\001\255\255\022\001\255\255\
\024\001\014\001\015\001\016\001\017\001\018\001\019\001\020\001\
\255\255\022\001\255\255\024\001\014\001\015\001\016\001\017\001\
\018\001\019\001\020\001\255\255\022\001\255\255\024\001\016\001\
\017\001\018\001\019\001\020\001\255\255\022\001\255\255\024\001\
\016\001\017\001\018\001\019\001\020\001\018\001\022\001\020\001\
\024\001\022\001\020\001\024\001\022\001\255\255\024\001"

let yynames_const = "\
  EOF\000\
  END\000\
  UPARAM\000\
  COMMA\000\
  LPAREN\000\
  RPAREN\000\
  LBRACKET\000\
  RBRACKET\000\
  DOT\000\
  "

let yynames_block = "\
  IDENT\000\
  PARAM\000\
  DOT_OP\000\
  FLOAT\000\
  STRING\000\
  BANG_OP\000\
  HAT_OP\000\
  STAR_OP\000\
  SLASH_OP\000\
  PLUS_OP\000\
  DASH_OP\000\
  LT_OP\000\
  GT_OP\000\
  EQ_OP\000\
  NE_OP\000\
  BAR_BAR_OP\000\
  AMPER_AMPER_OP\000\
  "

let yyact = [|
  (fun _ -> failwith "parser")
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : string) in
    Obj.repr(
# 111 "embedded/mbd_parser.mly"
    ( E_number _1 )
# 288 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : string) in
    Obj.repr(
# 113 "embedded/mbd_parser.mly"
    ( E_string _1 )
# 295 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : string) in
    Obj.repr(
# 115 "embedded/mbd_parser.mly"
    ( E_variable _1 )
# 302 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _3 = (Parsing.peek_val __caml_parser_env 1 : Mbd_ast.expression) in
    Obj.repr(
# 118 "embedded/mbd_parser.mly"
    ( E_uparameter_paren (_3) )
# 309 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _3 = (Parsing.peek_val __caml_parser_env 1 : Mbd_ast.expression) in
    Obj.repr(
# 120 "embedded/mbd_parser.mly"
    ( E_uparameter_bracket (_3) )
# 316 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    Obj.repr(
# 122 "embedded/mbd_parser.mly"
    ( E_uparameter )
# 322 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : string) in
    Obj.repr(
# 124 "embedded/mbd_parser.mly"
    ( E_parameter _1 )
# 329 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 3 : Mbd_ast.expression) in
    let _3 = (Parsing.peek_val __caml_parser_env 1 : 'expr_comma_list) in
    Obj.repr(
# 127 "embedded/mbd_parser.mly"
    ( E_apply (_1, _3) )
# 337 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 132 "embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 346 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 134 "embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 355 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 137 "embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 364 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 139 "embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 373 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 141 "embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 382 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 143 "embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 391 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 146 "embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 400 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 148 "embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 409 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 151 "embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 418 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 153 "embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 427 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 156 "embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 436 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'label) in
    Obj.repr(
# 159 "embedded/mbd_parser.mly"
    ( E_record_access (_1, _3) )
# 445 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _2 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 163 "embedded/mbd_parser.mly"
    ( mk_unary_application _1 _2 )
# 453 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _2 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 165 "embedded/mbd_parser.mly"
    ( mk_unary_application _1 _2 )
# 461 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _2 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 167 "embedded/mbd_parser.mly"
    ( mk_unary_application _1 _2 )
# 469 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _2 = (Parsing.peek_val __caml_parser_env 1 : Mbd_ast.expression) in
    Obj.repr(
# 170 "embedded/mbd_parser.mly"
    ( E_paren _2 )
# 476 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : string) in
    Obj.repr(
# 174 "embedded/mbd_parser.mly"
          ( _1 )
# 483 "embedded/mbd_parser.ml"
               : 'label))
; (fun __caml_parser_env ->
    Obj.repr(
# 178 "embedded/mbd_parser.mly"
    ( [ ] )
# 489 "embedded/mbd_parser.ml"
               : 'expr_comma_list))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : 'expr_comma_list1) in
    Obj.repr(
# 179 "embedded/mbd_parser.mly"
                     ( _1 )
# 496 "embedded/mbd_parser.ml"
               : 'expr_comma_list))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 183 "embedded/mbd_parser.mly"
         ( [ _1 ] )
# 503 "embedded/mbd_parser.ml"
               : 'expr_comma_list1))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'expr_comma_list1) in
    Obj.repr(
# 184 "embedded/mbd_parser.mly"
                                ( _1 :: _3 )
# 511 "embedded/mbd_parser.ml"
               : 'expr_comma_list1))
(* Entry expr *)
; (fun __caml_parser_env -> raise (Parsing.YYexit (Parsing.peek_val __caml_parser_env 0)))
|]
let yytables =
  { Parsing.actions=yyact;
    Parsing.transl_const=yytransl_const;
    Parsing.transl_block=yytransl_block;
    Parsing.lhs=yylhs;
    Parsing.len=yylen;
    Parsing.defred=yydefred;
    Parsing.dgoto=yydgoto;
    Parsing.sindex=yysindex;
    Parsing.rindex=yyrindex;
    Parsing.gindex=yygindex;
    Parsing.tablesize=yytablesize;
    Parsing.table=yytable;
    Parsing.check=yycheck;
    Parsing.error_function=parse_error;
    Parsing.names_const=yynames_const;
    Parsing.names_block=yynames_block }
let expr (lexfun : Lexing.lexbuf -> token) (lexbuf : Lexing.lexbuf) =
   (Parsing.yyparse yytables 1 lexfun lexbuf : Mbd_ast.expression)
