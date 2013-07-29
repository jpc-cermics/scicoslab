type token =
  | EOF
  | END
  | IDENT of (string)
  | PARAM of (string)
  | DOT_OP of (string)
  | NAT of (string)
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
  260 (* DOT_OP *);
  261 (* NAT *);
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
\001\000\003\000\002\000\002\000\004\000\004\000\000\000"

let yylen = "\002\000\
\001\000\001\000\001\000\001\000\004\000\004\000\001\000\004\000\
\003\000\003\000\003\000\003\000\003\000\003\000\003\000\003\000\
\003\000\003\000\003\000\003\000\002\000\002\000\002\000\003\000\
\003\000\001\000\000\000\001\000\001\000\003\000\002\000"

let yydefred = "\000\000\
\000\000\000\000\004\000\000\000\002\000\001\000\003\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\024\000\025\000\026\000\020\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\028\000\005\000\006\000\000\000\
\008\000\030\000"

let yydgoto = "\002\000\
\051\000\052\000\039\000\053\000"

let yysindex = "\003\000\
\034\255\000\000\000\000\238\254\000\000\000\000\000\000\034\255\
\034\255\034\255\034\255\034\255\092\255\001\255\007\255\248\254\
\248\254\248\254\076\255\049\255\014\255\034\255\034\255\034\255\
\034\255\034\255\034\255\034\255\034\255\034\255\034\255\034\255\
\034\255\251\254\009\255\000\000\000\000\000\000\000\000\249\254\
\011\255\011\255\194\255\194\255\181\255\181\255\139\255\139\255\
\092\255\118\255\163\255\253\254\000\000\000\000\000\000\034\255\
\000\000\000\000"

let yyrindex = "\000\000\
\000\000\000\000\000\000\001\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\034\000\000\000\000\000\018\000\
\035\000\052\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\016\255\000\000\000\000\000\000\000\000\000\000\000\000\069\000\
\084\000\099\000\112\000\125\000\136\000\147\000\156\000\165\000\
\171\000\168\000\021\255\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000"

let yygindex = "\000\000\
\255\255\000\000\000\000\244\255"

let yytablesize = 451
let yytable = "\013\000\
\007\000\022\000\014\000\001\000\015\000\034\000\016\000\017\000\
\018\000\019\000\020\000\035\000\033\000\033\000\021\000\038\000\
\054\000\023\000\057\000\022\000\040\000\041\000\042\000\043\000\
\044\000\045\000\046\000\047\000\048\000\049\000\050\000\033\000\
\055\000\031\000\022\000\003\000\004\000\027\000\005\000\006\000\
\007\000\008\000\029\000\058\000\000\000\009\000\010\000\000\000\
\000\000\000\000\000\000\021\000\021\000\000\000\011\000\000\000\
\012\000\022\000\023\000\024\000\025\000\026\000\027\000\028\000\
\029\000\030\000\031\000\032\000\019\000\033\000\000\000\000\000\
\037\000\000\000\000\000\000\000\000\000\000\000\000\000\021\000\
\000\000\000\000\000\000\017\000\022\000\023\000\024\000\025\000\
\026\000\027\000\028\000\029\000\030\000\031\000\032\000\021\000\
\033\000\036\000\018\000\000\000\022\000\023\000\024\000\025\000\
\026\000\027\000\028\000\029\000\030\000\031\000\032\000\015\000\
\033\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\021\000\000\000\000\000\016\000\000\000\022\000\023\000\
\024\000\025\000\026\000\027\000\028\000\029\000\030\000\012\000\
\032\000\000\000\033\000\000\000\000\000\000\000\021\000\000\000\
\000\000\000\000\013\000\022\000\023\000\024\000\025\000\026\000\
\027\000\028\000\000\000\011\000\000\000\000\000\000\000\033\000\
\000\000\000\000\000\000\000\000\014\000\000\000\021\000\010\000\
\000\000\000\000\009\000\022\000\023\000\024\000\025\000\026\000\
\027\000\028\000\029\000\030\000\031\000\032\000\056\000\033\000\
\021\000\000\000\000\000\000\000\000\000\022\000\023\000\024\000\
\025\000\026\000\000\000\000\000\000\000\021\000\000\000\000\000\
\000\000\033\000\022\000\023\000\024\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\033\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\007\000\000\000\000\000\000\000\
\000\000\007\000\007\000\007\000\007\000\007\000\007\000\007\000\
\007\000\007\000\007\000\007\000\007\000\023\000\007\000\000\000\
\007\000\000\000\023\000\023\000\023\000\023\000\023\000\023\000\
\023\000\023\000\023\000\023\000\023\000\023\000\022\000\023\000\
\000\000\023\000\000\000\022\000\022\000\022\000\022\000\022\000\
\022\000\022\000\022\000\022\000\022\000\022\000\022\000\021\000\
\022\000\000\000\022\000\000\000\021\000\021\000\021\000\021\000\
\021\000\021\000\021\000\021\000\021\000\021\000\021\000\021\000\
\019\000\021\000\000\000\021\000\000\000\000\000\019\000\019\000\
\019\000\019\000\019\000\019\000\019\000\019\000\019\000\019\000\
\019\000\000\000\019\000\000\000\019\000\017\000\017\000\017\000\
\017\000\017\000\017\000\017\000\017\000\017\000\017\000\017\000\
\000\000\017\000\000\000\017\000\018\000\018\000\018\000\018\000\
\018\000\018\000\018\000\018\000\018\000\018\000\018\000\000\000\
\018\000\000\000\018\000\015\000\015\000\015\000\015\000\015\000\
\015\000\015\000\015\000\015\000\000\000\015\000\000\000\015\000\
\016\000\016\000\016\000\016\000\016\000\016\000\016\000\016\000\
\016\000\000\000\016\000\000\000\016\000\012\000\012\000\012\000\
\012\000\012\000\012\000\012\000\000\000\012\000\000\000\012\000\
\013\000\013\000\013\000\013\000\013\000\013\000\013\000\000\000\
\013\000\000\000\013\000\011\000\011\000\011\000\011\000\011\000\
\000\000\011\000\000\000\011\000\014\000\014\000\014\000\014\000\
\014\000\010\000\014\000\010\000\014\000\010\000\009\000\010\000\
\009\000\000\000\009\000"

let yycheck = "\001\000\
\000\000\009\001\021\001\001\000\023\001\005\001\008\000\009\000\
\010\000\011\000\012\000\005\001\021\001\021\001\004\001\002\001\
\022\001\000\000\022\001\009\001\022\000\023\000\024\000\025\000\
\026\000\027\000\028\000\029\000\030\000\031\000\032\000\021\001\
\024\001\000\000\000\000\002\001\003\001\022\001\005\001\006\001\
\007\001\008\001\022\001\056\000\255\255\012\001\013\001\255\255\
\255\255\255\255\255\255\000\000\004\001\255\255\021\001\255\255\
\023\001\009\001\010\001\011\001\012\001\013\001\014\001\015\001\
\016\001\017\001\018\001\019\001\000\000\021\001\255\255\255\255\
\024\001\255\255\255\255\255\255\255\255\255\255\255\255\004\001\
\255\255\255\255\255\255\000\000\009\001\010\001\011\001\012\001\
\013\001\014\001\015\001\016\001\017\001\018\001\019\001\004\001\
\021\001\022\001\000\000\255\255\009\001\010\001\011\001\012\001\
\013\001\014\001\015\001\016\001\017\001\018\001\019\001\000\000\
\021\001\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\004\001\255\255\255\255\000\000\255\255\009\001\010\001\
\011\001\012\001\013\001\014\001\015\001\016\001\017\001\000\000\
\019\001\255\255\021\001\255\255\255\255\255\255\004\001\255\255\
\255\255\255\255\000\000\009\001\010\001\011\001\012\001\013\001\
\014\001\015\001\255\255\000\000\255\255\255\255\255\255\021\001\
\255\255\255\255\255\255\255\255\000\000\255\255\004\001\000\000\
\255\255\255\255\000\000\009\001\010\001\011\001\012\001\013\001\
\014\001\015\001\016\001\017\001\018\001\019\001\020\001\021\001\
\004\001\255\255\255\255\255\255\255\255\009\001\010\001\011\001\
\012\001\013\001\255\255\255\255\255\255\004\001\255\255\255\255\
\255\255\021\001\009\001\010\001\011\001\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\021\001\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\004\001\255\255\255\255\255\255\
\255\255\009\001\010\001\011\001\012\001\013\001\014\001\015\001\
\016\001\017\001\018\001\019\001\020\001\004\001\022\001\255\255\
\024\001\255\255\009\001\010\001\011\001\012\001\013\001\014\001\
\015\001\016\001\017\001\018\001\019\001\020\001\004\001\022\001\
\255\255\024\001\255\255\009\001\010\001\011\001\012\001\013\001\
\014\001\015\001\016\001\017\001\018\001\019\001\020\001\004\001\
\022\001\255\255\024\001\255\255\009\001\010\001\011\001\012\001\
\013\001\014\001\015\001\016\001\017\001\018\001\019\001\020\001\
\004\001\022\001\255\255\024\001\255\255\255\255\010\001\011\001\
\012\001\013\001\014\001\015\001\016\001\017\001\018\001\019\001\
\020\001\255\255\022\001\255\255\024\001\010\001\011\001\012\001\
\013\001\014\001\015\001\016\001\017\001\018\001\019\001\020\001\
\255\255\022\001\255\255\024\001\010\001\011\001\012\001\013\001\
\014\001\015\001\016\001\017\001\018\001\019\001\020\001\255\255\
\022\001\255\255\024\001\012\001\013\001\014\001\015\001\016\001\
\017\001\018\001\019\001\020\001\255\255\022\001\255\255\024\001\
\012\001\013\001\014\001\015\001\016\001\017\001\018\001\019\001\
\020\001\255\255\022\001\255\255\024\001\014\001\015\001\016\001\
\017\001\018\001\019\001\020\001\255\255\022\001\255\255\024\001\
\014\001\015\001\016\001\017\001\018\001\019\001\020\001\255\255\
\022\001\255\255\024\001\016\001\017\001\018\001\019\001\020\001\
\255\255\022\001\255\255\024\001\016\001\017\001\018\001\019\001\
\020\001\018\001\022\001\020\001\024\001\022\001\020\001\024\001\
\022\001\255\255\024\001"

let yynames_const = "\
  EOF\000\
  END\000\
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
  NAT\000\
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
# 293 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : string) in
    Obj.repr(
# 113 "embedded/mbd_parser.mly"
    ( E_number _1 )
# 300 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : string) in
    Obj.repr(
# 115 "embedded/mbd_parser.mly"
    ( E_string _1 )
# 307 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : string) in
    Obj.repr(
# 117 "embedded/mbd_parser.mly"
    ( E_variable _1 )
# 314 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 3 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 1 : string) in
    Obj.repr(
# 119 "embedded/mbd_parser.mly"
    ( E_parameter (_1 ^ _3))
# 322 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 3 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 1 : string) in
    Obj.repr(
# 121 "embedded/mbd_parser.mly"
    ( E_parameter (_1 ^ _3))
# 330 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : string) in
    Obj.repr(
# 123 "embedded/mbd_parser.mly"
    ( E_parameter _1 )
# 337 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 3 : Mbd_ast.expression) in
    let _3 = (Parsing.peek_val __caml_parser_env 1 : 'expr_comma_list) in
    Obj.repr(
# 126 "embedded/mbd_parser.mly"
    ( E_apply (_1, _3) )
# 345 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 131 "embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 354 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 133 "embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 363 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 136 "embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 372 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 138 "embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 381 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 140 "embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 390 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 142 "embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 399 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 145 "embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 408 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 147 "embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 417 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 150 "embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 426 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 152 "embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 435 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 155 "embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 444 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'label) in
    Obj.repr(
# 158 "embedded/mbd_parser.mly"
    ( E_record_access (_1, _3) )
# 453 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _2 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 162 "embedded/mbd_parser.mly"
    ( mk_unary_application _1 _2 )
# 461 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _2 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 164 "embedded/mbd_parser.mly"
    ( mk_unary_application _1 _2 )
# 469 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _2 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 166 "embedded/mbd_parser.mly"
    ( mk_unary_application _1 _2 )
# 477 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _2 = (Parsing.peek_val __caml_parser_env 1 : Mbd_ast.expression) in
    Obj.repr(
# 169 "embedded/mbd_parser.mly"
    ( E_paren _2 )
# 484 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _2 = (Parsing.peek_val __caml_parser_env 1 : Mbd_ast.expression) in
    Obj.repr(
# 172 "embedded/mbd_parser.mly"
    ( E_bracket _2 )
# 491 "embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : string) in
    Obj.repr(
# 176 "embedded/mbd_parser.mly"
          ( _1 )
# 498 "embedded/mbd_parser.ml"
               : 'label))
; (fun __caml_parser_env ->
    Obj.repr(
# 180 "embedded/mbd_parser.mly"
    ( [ ] )
# 504 "embedded/mbd_parser.ml"
               : 'expr_comma_list))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : 'expr_comma_list1) in
    Obj.repr(
# 181 "embedded/mbd_parser.mly"
                     ( _1 )
# 511 "embedded/mbd_parser.ml"
               : 'expr_comma_list))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 185 "embedded/mbd_parser.mly"
         ( [ _1 ] )
# 518 "embedded/mbd_parser.ml"
               : 'expr_comma_list1))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'expr_comma_list1) in
    Obj.repr(
# 186 "embedded/mbd_parser.mly"
                                ( _1 :: _3 )
# 526 "embedded/mbd_parser.ml"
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
