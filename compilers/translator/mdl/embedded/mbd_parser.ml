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
  | SEMI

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

# 55 "./embedded/mbd_parser.ml"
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
  282 (* SEMI *);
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
\001\000\001\000\002\000\002\000\002\000\002\000\002\000\002\000\
\002\000\002\000\002\000\002\000\002\000\002\000\002\000\002\000\
\002\000\002\000\002\000\002\000\002\000\002\000\002\000\002\000\
\002\000\002\000\004\000\003\000\003\000\005\000\005\000\000\000"

let yylen = "\002\000\
\001\000\002\000\001\000\001\000\001\000\004\000\004\000\001\000\
\001\000\004\000\003\000\003\000\003\000\003\000\003\000\003\000\
\003\000\003\000\003\000\003\000\003\000\003\000\002\000\002\000\
\002\000\003\000\001\000\000\000\001\000\001\000\003\000\002\000"

let yydefred = "\000\000\
\000\000\000\000\005\000\009\000\000\000\003\000\004\000\000\000\
\000\000\000\000\000\000\032\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\002\000\000\000\000\000\026\000\027\000\022\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\029\000\006\000\007\000\000\000\010\000\
\031\000"

let yydgoto = "\002\000\
\012\000\050\000\051\000\038\000\052\000"

let yysindex = "\003\000\
\072\255\000\000\000\000\000\000\010\255\000\000\000\000\072\255\
\072\255\072\255\072\255\000\000\030\255\072\255\072\255\240\254\
\240\254\240\254\087\255\009\255\072\255\072\255\072\255\072\255\
\072\255\072\255\072\255\072\255\072\255\072\255\072\255\072\255\
\000\000\114\255\048\255\000\000\000\000\000\000\250\254\253\254\
\253\254\224\255\224\255\215\255\215\255\166\255\166\255\143\255\
\202\255\185\255\246\254\000\000\000\000\000\000\072\255\000\000\
\000\000"

let yyrindex = "\000\000\
\000\000\000\000\000\000\000\000\001\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\016\000\000\000\000\000\019\000\
\037\000\055\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\251\254\
\000\000\000\000\000\000\000\000\000\000\000\000\073\000\090\000\
\107\000\122\000\137\000\150\000\163\000\174\000\185\000\193\000\
\188\000\012\255\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000"

let yygindex = "\000\000\
\000\000\255\255\000\000\000\000\233\255"

let yytablesize = 475
let yytable = "\013\000\
\008\000\020\000\021\000\001\000\032\000\021\000\016\000\017\000\
\018\000\019\000\037\000\056\000\034\000\035\000\032\000\001\000\
\028\000\032\000\025\000\039\000\040\000\041\000\042\000\043\000\
\044\000\045\000\046\000\047\000\048\000\049\000\014\000\057\000\
\015\000\030\000\020\000\000\000\024\000\000\000\021\000\022\000\
\023\000\024\000\025\000\026\000\027\000\028\000\029\000\030\000\
\031\000\000\000\032\000\000\000\020\000\000\000\023\000\033\000\
\021\000\022\000\023\000\024\000\025\000\026\000\027\000\028\000\
\029\000\030\000\031\000\000\000\032\000\000\000\000\000\054\000\
\021\000\003\000\004\000\005\000\000\000\006\000\007\000\008\000\
\000\000\000\000\000\000\009\000\010\000\000\000\000\000\000\000\
\000\000\019\000\000\000\020\000\011\000\000\000\000\000\021\000\
\022\000\023\000\024\000\025\000\026\000\027\000\028\000\029\000\
\030\000\031\000\020\000\032\000\036\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\020\000\000\000\
\000\000\017\000\021\000\022\000\023\000\024\000\025\000\026\000\
\027\000\028\000\029\000\030\000\031\000\000\000\032\000\053\000\
\018\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\020\000\000\000\014\000\000\000\021\000\
\022\000\023\000\024\000\025\000\026\000\027\000\028\000\029\000\
\030\000\031\000\015\000\032\000\000\000\000\000\000\000\000\000\
\000\000\000\000\020\000\000\000\000\000\013\000\021\000\022\000\
\023\000\024\000\025\000\026\000\027\000\000\000\000\000\000\000\
\016\000\000\000\032\000\012\000\000\000\020\000\000\000\000\000\
\011\000\021\000\022\000\023\000\024\000\025\000\026\000\027\000\
\028\000\029\000\030\000\031\000\055\000\032\000\020\000\000\000\
\000\000\000\000\021\000\022\000\023\000\024\000\025\000\026\000\
\027\000\028\000\029\000\020\000\031\000\000\000\032\000\021\000\
\022\000\023\000\024\000\025\000\020\000\000\000\000\000\000\000\
\021\000\022\000\023\000\032\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\032\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\008\000\000\000\000\000\
\000\000\008\000\008\000\008\000\008\000\008\000\008\000\008\000\
\008\000\008\000\008\000\008\000\008\000\000\000\008\000\025\000\
\008\000\000\000\008\000\025\000\025\000\025\000\025\000\025\000\
\025\000\025\000\025\000\025\000\025\000\025\000\025\000\000\000\
\025\000\024\000\025\000\000\000\025\000\024\000\024\000\024\000\
\024\000\024\000\024\000\024\000\024\000\024\000\024\000\024\000\
\024\000\000\000\024\000\023\000\024\000\000\000\024\000\023\000\
\023\000\023\000\023\000\023\000\023\000\023\000\023\000\023\000\
\023\000\023\000\023\000\000\000\023\000\021\000\023\000\000\000\
\023\000\000\000\021\000\021\000\021\000\021\000\021\000\021\000\
\021\000\021\000\021\000\021\000\021\000\000\000\021\000\000\000\
\021\000\000\000\021\000\019\000\019\000\019\000\019\000\019\000\
\019\000\019\000\019\000\019\000\019\000\019\000\000\000\019\000\
\000\000\019\000\000\000\019\000\020\000\020\000\020\000\020\000\
\020\000\020\000\020\000\020\000\020\000\020\000\020\000\000\000\
\020\000\000\000\020\000\000\000\020\000\017\000\017\000\017\000\
\017\000\017\000\017\000\017\000\017\000\017\000\000\000\017\000\
\000\000\017\000\000\000\017\000\018\000\018\000\018\000\018\000\
\018\000\018\000\018\000\018\000\018\000\000\000\018\000\000\000\
\018\000\000\000\018\000\014\000\014\000\014\000\014\000\014\000\
\014\000\014\000\000\000\014\000\000\000\014\000\000\000\014\000\
\015\000\015\000\015\000\015\000\015\000\015\000\015\000\000\000\
\015\000\000\000\015\000\000\000\015\000\013\000\013\000\013\000\
\013\000\013\000\000\000\013\000\000\000\013\000\000\000\013\000\
\016\000\016\000\016\000\016\000\016\000\012\000\016\000\012\000\
\016\000\012\000\016\000\012\000\011\000\012\000\011\000\000\000\
\011\000\000\000\011\000"

let yycheck = "\001\000\
\000\000\005\001\009\001\001\000\021\001\009\001\008\000\009\000\
\010\000\011\000\002\001\022\001\014\000\015\000\021\001\000\000\
\022\001\021\001\000\000\021\000\022\000\023\000\024\000\025\000\
\026\000\027\000\028\000\029\000\030\000\031\000\021\001\055\000\
\023\001\022\001\005\001\255\255\000\000\255\255\009\001\010\001\
\011\001\012\001\013\001\014\001\015\001\016\001\017\001\018\001\
\019\001\255\255\021\001\255\255\005\001\255\255\000\000\026\001\
\009\001\010\001\011\001\012\001\013\001\014\001\015\001\016\001\
\017\001\018\001\019\001\255\255\021\001\255\255\255\255\024\001\
\000\000\002\001\003\001\004\001\255\255\006\001\007\001\008\001\
\255\255\255\255\255\255\012\001\013\001\255\255\255\255\255\255\
\255\255\000\000\255\255\005\001\021\001\255\255\255\255\009\001\
\010\001\011\001\012\001\013\001\014\001\015\001\016\001\017\001\
\018\001\019\001\000\000\021\001\022\001\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\005\001\255\255\
\255\255\000\000\009\001\010\001\011\001\012\001\013\001\014\001\
\015\001\016\001\017\001\018\001\019\001\255\255\021\001\022\001\
\000\000\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\005\001\255\255\000\000\255\255\009\001\
\010\001\011\001\012\001\013\001\014\001\015\001\016\001\017\001\
\018\001\019\001\000\000\021\001\255\255\255\255\255\255\255\255\
\255\255\255\255\005\001\255\255\255\255\000\000\009\001\010\001\
\011\001\012\001\013\001\014\001\015\001\255\255\255\255\255\255\
\000\000\255\255\021\001\000\000\255\255\005\001\255\255\255\255\
\000\000\009\001\010\001\011\001\012\001\013\001\014\001\015\001\
\016\001\017\001\018\001\019\001\020\001\021\001\005\001\255\255\
\255\255\255\255\009\001\010\001\011\001\012\001\013\001\014\001\
\015\001\016\001\017\001\005\001\019\001\255\255\021\001\009\001\
\010\001\011\001\012\001\013\001\005\001\255\255\255\255\255\255\
\009\001\010\001\011\001\021\001\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\021\001\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\005\001\255\255\255\255\
\255\255\009\001\010\001\011\001\012\001\013\001\014\001\015\001\
\016\001\017\001\018\001\019\001\020\001\255\255\022\001\005\001\
\024\001\255\255\026\001\009\001\010\001\011\001\012\001\013\001\
\014\001\015\001\016\001\017\001\018\001\019\001\020\001\255\255\
\022\001\005\001\024\001\255\255\026\001\009\001\010\001\011\001\
\012\001\013\001\014\001\015\001\016\001\017\001\018\001\019\001\
\020\001\255\255\022\001\005\001\024\001\255\255\026\001\009\001\
\010\001\011\001\012\001\013\001\014\001\015\001\016\001\017\001\
\018\001\019\001\020\001\255\255\022\001\005\001\024\001\255\255\
\026\001\255\255\010\001\011\001\012\001\013\001\014\001\015\001\
\016\001\017\001\018\001\019\001\020\001\255\255\022\001\255\255\
\024\001\255\255\026\001\010\001\011\001\012\001\013\001\014\001\
\015\001\016\001\017\001\018\001\019\001\020\001\255\255\022\001\
\255\255\024\001\255\255\026\001\010\001\011\001\012\001\013\001\
\014\001\015\001\016\001\017\001\018\001\019\001\020\001\255\255\
\022\001\255\255\024\001\255\255\026\001\012\001\013\001\014\001\
\015\001\016\001\017\001\018\001\019\001\020\001\255\255\022\001\
\255\255\024\001\255\255\026\001\012\001\013\001\014\001\015\001\
\016\001\017\001\018\001\019\001\020\001\255\255\022\001\255\255\
\024\001\255\255\026\001\014\001\015\001\016\001\017\001\018\001\
\019\001\020\001\255\255\022\001\255\255\024\001\255\255\026\001\
\014\001\015\001\016\001\017\001\018\001\019\001\020\001\255\255\
\022\001\255\255\024\001\255\255\026\001\016\001\017\001\018\001\
\019\001\020\001\255\255\022\001\255\255\024\001\255\255\026\001\
\016\001\017\001\018\001\019\001\020\001\018\001\022\001\020\001\
\024\001\022\001\026\001\024\001\020\001\026\001\022\001\255\255\
\024\001\255\255\026\001"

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
  SEMI\000\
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
    let _1 = (Parsing.peek_val __caml_parser_env 0 : 'expr) in
    Obj.repr(
# 111 "./embedded/mbd_parser.mly"
         ( _1 )
# 302 "./embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 1 : 'expr) in
    Obj.repr(
# 112 "./embedded/mbd_parser.mly"
              ( _1 )
# 309 "./embedded/mbd_parser.ml"
               : Mbd_ast.expression))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : string) in
    Obj.repr(
# 117 "./embedded/mbd_parser.mly"
    ( E_number _1 )
# 316 "./embedded/mbd_parser.ml"
               : 'expr))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : string) in
    Obj.repr(
# 119 "./embedded/mbd_parser.mly"
    ( E_string _1 )
# 323 "./embedded/mbd_parser.ml"
               : 'expr))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : string) in
    Obj.repr(
# 121 "./embedded/mbd_parser.mly"
    ( E_variable _1 )
# 330 "./embedded/mbd_parser.ml"
               : 'expr))
; (fun __caml_parser_env ->
    let _3 = (Parsing.peek_val __caml_parser_env 1 : 'expr) in
    Obj.repr(
# 124 "./embedded/mbd_parser.mly"
    ( E_uparameter_paren (_3) )
# 337 "./embedded/mbd_parser.ml"
               : 'expr))
; (fun __caml_parser_env ->
    let _3 = (Parsing.peek_val __caml_parser_env 1 : 'expr) in
    Obj.repr(
# 126 "./embedded/mbd_parser.mly"
    ( E_uparameter_bracket (_3) )
# 344 "./embedded/mbd_parser.ml"
               : 'expr))
; (fun __caml_parser_env ->
    Obj.repr(
# 128 "./embedded/mbd_parser.mly"
    ( E_uparameter )
# 350 "./embedded/mbd_parser.ml"
               : 'expr))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : string) in
    Obj.repr(
# 130 "./embedded/mbd_parser.mly"
    ( E_parameter _1 )
# 357 "./embedded/mbd_parser.ml"
               : 'expr))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 3 : 'expr) in
    let _3 = (Parsing.peek_val __caml_parser_env 1 : 'expr_comma_list) in
    Obj.repr(
# 133 "./embedded/mbd_parser.mly"
    ( E_apply (_1, _3) )
# 365 "./embedded/mbd_parser.ml"
               : 'expr))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'expr) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'expr) in
    Obj.repr(
# 138 "./embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 374 "./embedded/mbd_parser.ml"
               : 'expr))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'expr) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'expr) in
    Obj.repr(
# 140 "./embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 383 "./embedded/mbd_parser.ml"
               : 'expr))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'expr) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'expr) in
    Obj.repr(
# 143 "./embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 392 "./embedded/mbd_parser.ml"
               : 'expr))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'expr) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'expr) in
    Obj.repr(
# 145 "./embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 401 "./embedded/mbd_parser.ml"
               : 'expr))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'expr) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'expr) in
    Obj.repr(
# 147 "./embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 410 "./embedded/mbd_parser.ml"
               : 'expr))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'expr) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'expr) in
    Obj.repr(
# 149 "./embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 419 "./embedded/mbd_parser.ml"
               : 'expr))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'expr) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'expr) in
    Obj.repr(
# 152 "./embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 428 "./embedded/mbd_parser.ml"
               : 'expr))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'expr) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'expr) in
    Obj.repr(
# 154 "./embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 437 "./embedded/mbd_parser.ml"
               : 'expr))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'expr) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'expr) in
    Obj.repr(
# 157 "./embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 446 "./embedded/mbd_parser.ml"
               : 'expr))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'expr) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'expr) in
    Obj.repr(
# 159 "./embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 455 "./embedded/mbd_parser.ml"
               : 'expr))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'expr) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'expr) in
    Obj.repr(
# 162 "./embedded/mbd_parser.mly"
    ( mk_infix_application _1 _2 _3 )
# 464 "./embedded/mbd_parser.ml"
               : 'expr))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'expr) in
    let _2 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'label) in
    Obj.repr(
# 165 "./embedded/mbd_parser.mly"
    ( E_record_access (_1, _3) )
# 473 "./embedded/mbd_parser.ml"
               : 'expr))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _2 = (Parsing.peek_val __caml_parser_env 0 : 'expr) in
    Obj.repr(
# 169 "./embedded/mbd_parser.mly"
    ( mk_unary_application _1 _2 )
# 481 "./embedded/mbd_parser.ml"
               : 'expr))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _2 = (Parsing.peek_val __caml_parser_env 0 : 'expr) in
    Obj.repr(
# 171 "./embedded/mbd_parser.mly"
    ( mk_unary_application _1 _2 )
# 489 "./embedded/mbd_parser.ml"
               : 'expr))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 1 : string) in
    let _2 = (Parsing.peek_val __caml_parser_env 0 : 'expr) in
    Obj.repr(
# 173 "./embedded/mbd_parser.mly"
    ( mk_unary_application _1 _2 )
# 497 "./embedded/mbd_parser.ml"
               : 'expr))
; (fun __caml_parser_env ->
    let _2 = (Parsing.peek_val __caml_parser_env 1 : 'expr) in
    Obj.repr(
# 176 "./embedded/mbd_parser.mly"
    ( E_paren _2 )
# 504 "./embedded/mbd_parser.ml"
               : 'expr))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : string) in
    Obj.repr(
# 180 "./embedded/mbd_parser.mly"
          ( _1 )
# 511 "./embedded/mbd_parser.ml"
               : 'label))
; (fun __caml_parser_env ->
    Obj.repr(
# 184 "./embedded/mbd_parser.mly"
    ( [ ] )
# 517 "./embedded/mbd_parser.ml"
               : 'expr_comma_list))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : 'expr_comma_list1) in
    Obj.repr(
# 185 "./embedded/mbd_parser.mly"
                     ( _1 )
# 524 "./embedded/mbd_parser.ml"
               : 'expr_comma_list))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : 'expr) in
    Obj.repr(
# 189 "./embedded/mbd_parser.mly"
         ( [ _1 ] )
# 531 "./embedded/mbd_parser.ml"
               : 'expr_comma_list1))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'expr) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'expr_comma_list1) in
    Obj.repr(
# 190 "./embedded/mbd_parser.mly"
                                ( _1 :: _3 )
# 539 "./embedded/mbd_parser.ml"
               : 'expr_comma_list1))
(* Entry expression *)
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
let expression (lexfun : Lexing.lexbuf -> token) (lexbuf : Lexing.lexbuf) =
   (Parsing.yyparse yytables 1 lexfun lexbuf : Mbd_ast.expression)
