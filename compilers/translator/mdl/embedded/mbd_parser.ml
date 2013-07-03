type token =
  | EOF
  | END
  | IDENT of (string)
  | PARAM of (string)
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
# 2 "./embedded/mbd_parser.mly"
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

# 53 "./embedded/mbd_parser.ml"
let yytransl_const = [|
    0 (* EOF *);
  257 (* END *);
  275 (* COMMA *);
  276 (* LPAREN *);
  277 (* RPAREN *);
  278 (* LBRACKET *);
  279 (* RBRACKET *);
  280 (* DOT *);
    0|]

let yytransl_block = [|
  258 (* IDENT *);
  259 (* PARAM *);
  260 (* DOT_OP *);
  261 (* FLOAT *);
  262 (* STRING *);
  263 (* BANG_OP *);
  264 (* HAT_OP *);
  265 (* STAR_OP *);
  266 (* SLASH_OP *);
  267 (* PLUS_OP *);
  268 (* DASH_OP *);
  269 (* LT_OP *);
  270 (* GT_OP *);
  271 (* EQ_OP *);
  272 (* NE_OP *);
  273 (* BAR_BAR_OP *);
  274 (* AMPER_AMPER_OP *);
    0|]

let yylhs = "\255\255\
\001\000\001\000\001\000\001\000\001\000\001\000\001\000\001\000\
\001\000\001\000\001\000\001\000\001\000\001\000\001\000\001\000\
\001\000\001\000\001\000\001\000\001\000\001\000\003\000\002\000\
\002\000\004\000\004\000\000\000"

let yylen = "\002\000\
\001\000\001\000\001\000\001\000\004\000\003\000\003\000\003\000\
\003\000\003\000\003\000\003\000\003\000\003\000\003\000\003\000\
\003\000\002\000\002\000\002\000\003\000\003\000\001\000\000\000\
\001\000\001\000\003\000\002\000"

let yydefred = "\000\000\
\000\000\000\000\003\000\004\000\001\000\002\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\021\000\022\000\
\023\000\017\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\025\000\
\000\000\005\000\027\000"

let yydgoto = "\002\000\
\046\000\047\000\034\000\048\000"

let yysindex = "\002\000\
\032\255\000\000\000\000\000\000\000\000\000\000\032\255\032\255\
\032\255\032\255\032\255\162\255\240\254\240\254\240\254\086\255\
\057\255\003\255\032\255\032\255\032\255\032\255\032\255\032\255\
\032\255\032\255\032\255\032\255\032\255\032\255\000\000\000\000\
\000\000\000\000\250\254\028\255\028\255\037\255\037\255\177\255\
\177\255\130\255\130\255\162\255\110\255\145\255\246\254\000\000\
\032\255\000\000\000\000"

let yyrindex = "\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\012\000\001\000\017\000\033\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\248\254\000\000\000\000\
\000\000\000\000\049\000\064\000\079\000\092\000\105\000\116\000\
\127\000\136\000\145\000\151\000\148\000\251\254\000\000\000\000\
\000\000\000\000\000\000"

let yygindex = "\000\000\
\255\255\000\000\000\000\222\255"

let yytablesize = 430
let yytable = "\012\000\
\020\000\019\000\001\000\030\000\033\000\013\000\014\000\015\000\
\016\000\017\000\050\000\028\000\024\000\030\000\051\000\026\000\
\019\000\035\000\036\000\037\000\038\000\039\000\040\000\041\000\
\042\000\043\000\044\000\045\000\000\000\000\000\000\000\018\000\
\018\000\003\000\004\000\019\000\005\000\006\000\007\000\000\000\
\018\000\000\000\008\000\009\000\019\000\020\000\021\000\030\000\
\016\000\000\000\000\000\010\000\000\000\011\000\000\000\000\000\
\030\000\000\000\000\000\000\000\018\000\000\000\000\000\014\000\
\019\000\020\000\021\000\022\000\023\000\024\000\025\000\026\000\
\027\000\028\000\029\000\000\000\030\000\000\000\015\000\032\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\018\000\000\000\012\000\000\000\019\000\020\000\021\000\
\022\000\023\000\024\000\025\000\026\000\027\000\028\000\029\000\
\013\000\030\000\031\000\000\000\000\000\000\000\000\000\000\000\
\000\000\018\000\000\000\009\000\000\000\019\000\020\000\021\000\
\022\000\023\000\024\000\025\000\026\000\027\000\010\000\029\000\
\000\000\030\000\000\000\000\000\000\000\018\000\000\000\008\000\
\000\000\019\000\020\000\021\000\022\000\023\000\024\000\025\000\
\011\000\000\000\000\000\007\000\018\000\030\000\006\000\000\000\
\019\000\020\000\021\000\022\000\023\000\024\000\025\000\026\000\
\027\000\028\000\029\000\049\000\030\000\018\000\000\000\000\000\
\000\000\019\000\020\000\021\000\022\000\023\000\024\000\025\000\
\026\000\027\000\028\000\029\000\018\000\030\000\000\000\000\000\
\019\000\020\000\021\000\022\000\023\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\030\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\020\000\000\000\000\000\000\000\
\020\000\020\000\020\000\020\000\020\000\020\000\020\000\020\000\
\020\000\020\000\020\000\020\000\019\000\020\000\000\000\020\000\
\019\000\019\000\019\000\019\000\019\000\019\000\019\000\019\000\
\019\000\019\000\019\000\019\000\018\000\019\000\000\000\019\000\
\018\000\018\000\018\000\018\000\018\000\018\000\018\000\018\000\
\018\000\018\000\018\000\018\000\016\000\018\000\000\000\018\000\
\000\000\016\000\016\000\016\000\016\000\016\000\016\000\016\000\
\016\000\016\000\016\000\016\000\000\000\016\000\000\000\016\000\
\014\000\014\000\014\000\014\000\014\000\014\000\014\000\014\000\
\014\000\014\000\014\000\000\000\014\000\000\000\014\000\015\000\
\015\000\015\000\015\000\015\000\015\000\015\000\015\000\015\000\
\015\000\015\000\000\000\015\000\000\000\015\000\012\000\012\000\
\012\000\012\000\012\000\012\000\012\000\012\000\012\000\000\000\
\012\000\000\000\012\000\013\000\013\000\013\000\013\000\013\000\
\013\000\013\000\013\000\013\000\000\000\013\000\000\000\013\000\
\009\000\009\000\009\000\009\000\009\000\009\000\009\000\000\000\
\009\000\000\000\009\000\010\000\010\000\010\000\010\000\010\000\
\010\000\010\000\000\000\010\000\000\000\010\000\008\000\008\000\
\008\000\008\000\008\000\000\000\008\000\000\000\008\000\011\000\
\011\000\011\000\011\000\011\000\007\000\011\000\007\000\011\000\
\007\000\006\000\007\000\006\000\000\000\006\000"

let yycheck = "\001\000\
\000\000\008\001\001\000\020\001\002\001\007\000\008\000\009\000\
\010\000\011\000\021\001\000\000\021\001\020\001\049\000\021\001\
\000\000\019\000\020\000\021\000\022\000\023\000\024\000\025\000\
\026\000\027\000\028\000\029\000\255\255\255\255\255\255\004\001\
\000\000\002\001\003\001\008\001\005\001\006\001\007\001\255\255\
\004\001\255\255\011\001\012\001\008\001\009\001\010\001\020\001\
\000\000\255\255\255\255\020\001\255\255\022\001\255\255\255\255\
\020\001\255\255\255\255\255\255\004\001\255\255\255\255\000\000\
\008\001\009\001\010\001\011\001\012\001\013\001\014\001\015\001\
\016\001\017\001\018\001\255\255\020\001\255\255\000\000\023\001\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\004\001\255\255\000\000\255\255\008\001\009\001\010\001\
\011\001\012\001\013\001\014\001\015\001\016\001\017\001\018\001\
\000\000\020\001\021\001\255\255\255\255\255\255\255\255\255\255\
\255\255\004\001\255\255\000\000\255\255\008\001\009\001\010\001\
\011\001\012\001\013\001\014\001\015\001\016\001\000\000\018\001\
\255\255\020\001\255\255\255\255\255\255\004\001\255\255\000\000\
\255\255\008\001\009\001\010\001\011\001\012\001\013\001\014\001\
\000\000\255\255\255\255\000\000\004\001\020\001\000\000\255\255\
\008\001\009\001\010\001\011\001\012\001\013\001\014\001\015\001\
\016\001\017\001\018\001\019\001\020\001\004\001\255\255\255\255\
\255\255\008\001\009\001\010\001\011\001\012\001\013\001\014\001\
\015\001\016\001\017\001\018\001\004\001\020\001\255\255\255\255\
\008\001\009\001\010\001\011\001\012\001\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\020\001\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\004\001\255\255\255\255\255\255\
\008\001\009\001\010\001\011\001\012\001\013\001\014\001\015\001\
\016\001\017\001\018\001\019\001\004\001\021\001\255\255\023\001\
\008\001\009\001\010\001\011\001\012\001\013\001\014\001\015\001\
\016\001\017\001\018\001\019\001\004\001\021\001\255\255\023\001\
\008\001\009\001\010\001\011\001\012\001\013\001\014\001\015\001\
\016\001\017\001\018\001\019\001\004\001\021\001\255\255\023\001\
\255\255\009\001\010\001\011\001\012\001\013\001\014\001\015\001\
\016\001\017\001\018\001\019\001\255\255\021\001\255\255\023\001\
\009\001\010\001\011\001\012\001\013\001\014\001\015\001\016\001\
\017\001\018\001\019\001\255\255\021\001\255\255\023\001\009\001\
\010\001\011\001\012\001\013\001\014\001\015\001\016\001\017\001\
\018\001\019\001\255\255\021\001\255\255\023\001\011\001\012\001\
\013\001\014\001\015\001\016\001\017\001\018\001\019\001\255\255\
\021\001\255\255\023\001\011\001\012\001\013\001\014\001\015\001\
\016\001\017\001\018\001\019\001\255\255\021\001\255\255\023\001\
\013\001\014\001\015\001\016\001\017\001\018\001\019\001\255\255\
\021\001\255\255\023\001\013\001\014\001\015\001\016\001\017\001\
\018\001\019\001\255\255\021\001\255\255\023\001\015\001\016\001\
\017\001\018\001\019\001\255\255\021\001\255\255\023\001\015\001\
\016\001\017\001\018\001\019\001\017\001\021\001\019\001\023\001\
\021\001\019\001\023\001\021\001\255\255\023\001"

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
# 109 "./embedded/mbd_parser.mly"
    ( E_number _1 )
# 281 "./embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : string) in
    Obj.repr(
# 111 "./embedded/mbd_parser.mly"
    ( E_string _1 )
# 288 "./embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : string) in
    Obj.repr(
# 113 "./embedded/mbd_parser.mly"
    ( E_variable _1 )
# 295 "./embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : string) in
    Obj.repr(
# 115 "./embedded/mbd_parser.mly"
    ( E_parameter _1 )
# 302 "./embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 3 : Mbd_ast.expression) in
    let _3 = (Parsing.peek_val __caml_parser_env 1 : 'expr_comma_list) in
    Obj.repr(
# 117 "./embedded/mbd_parser.mly"
    ( E_apply (_1, _3) )
# 310 "./embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 122 "./embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 319 "./embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 124 "./embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 328 "./embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 127 "./embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 337 "./embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 129 "./embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 346 "./embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 131 "./embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 355 "./embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 133 "./embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 364 "./embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 136 "./embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 373 "./embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 138 "./embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 382 "./embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 141 "./embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 391 "./embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 143 "./embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 400 "./embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 146 "./embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 409 "./embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'label) in
    Obj.repr(
# 149 "./embedded/mbd_parser.mly"
    ( E_record_access (_1, _3) )
# 418 "./embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _2 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 153 "./embedded/mbd_parser.mly"
    ( mk_unary_application _1 _2 )
# 426 "./embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _2 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 155 "./embedded/mbd_parser.mly"
    ( mk_unary_application _1 _2 )
# 434 "./embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _2 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 157 "./embedded/mbd_parser.mly"
    ( mk_unary_application _1 _2 )
# 442 "./embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _2 = (Parsing.peek_val __caml_parser_env 1 : Mbd_ast.expression) in
    Obj.repr(
# 160 "./embedded/mbd_parser.mly"
    ( E_paren _2 )
# 449 "./embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _2 = (Parsing.peek_val __caml_parser_env 1 : Mbd_ast.expression) in
    Obj.repr(
# 163 "./embedded/mbd_parser.mly"
    ( E_bracket _2 )
# 456 "./embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : string) in
    Obj.repr(
# 167 "./embedded/mbd_parser.mly"
          ( _1 )
# 463 "./embedded/mbd_parser.ml"
               : 'label))
; (fun __caml_parser_env ->
    Obj.repr(
# 171 "./embedded/mbd_parser.mly"
    ( [ ] )
# 469 "./embedded/mbd_parser.ml"
               : 'expr_comma_list))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : 'expr_comma_list1) in
    Obj.repr(
# 172 "./embedded/mbd_parser.mly"
                     ( _1 )
# 476 "./embedded/mbd_parser.ml"
               : 'expr_comma_list))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : Mbd_ast.expression) in
    Obj.repr(
# 176 "./embedded/mbd_parser.mly"
         ( [ _1 ] )
# 483 "./embedded/mbd_parser.ml"
               : 'expr_comma_list1))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Mbd_ast.expression) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'expr_comma_list1) in
    Obj.repr(
# 177 "./embedded/mbd_parser.mly"
                                ( _1 :: _3 )
# 491 "./embedded/mbd_parser.ml"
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
