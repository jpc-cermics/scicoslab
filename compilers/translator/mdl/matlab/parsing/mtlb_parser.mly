/***********************************************************************/
/*  Parser Matlab                                                      */
/***********************************************************************/

%{

open Mtlb_ast;;

(* open Ast_mtlb_to_source *)

(* *)

let rec mk_expr_list1  = function
    [] ->  []
  | Sep(y)::Expr(x)::elts -> (Exprsep(x,y) :: mk_expr_list1 elts)
  | _ -> []

let rec check_expr_list = function
    [] -> true
  | Sep(_)::Expr(_)::elts -> check_expr_list elts
  | _ -> false

let rec mk_expr_list  x =
  if false && (check_expr_list x)= false then
    (
     Format.printf "%s" "BUG \n";
     Myformat.printf "%a" Mtlb_ast_to_source.print_expr_or_sep_list x;
    );
  List.rev (mk_expr_list1 x)
;;

(* counts the EOF ended functions and the end ended function *)

let rec ast_check_fct exprs =
  fct_count_exprs_list exprs

and fct_count_exprs_list  = function
    [] -> (0,0)
  | elt::elts ->
      let (a,b)= (fct_count_exprsep_list elt) in
      let (c,d)= (fct_count_exprs_list elts) in
      (a+c,b+d);

and  fct_count_exprsep_list = function
    [] -> (0,0)
  | elt::elts ->
      let (a,b)= fct_count_exprsep elt in
      let (c,d)= fct_count_exprsep_list elts in
      (a+c,b+d);

and fct_count_exprsep = function
    Exprsep(Command(MFunction (x)),_) -> fct_count_mfunction x
  | _ -> (0,0)

and fct_count_mfunction = function
    FunctionNoRet ( _ , Body ( _ , opt_list, x ) ) ->
      fct_count_fun opt_list x
  | FunctionNoRet ( _ , SimpleBody ( opt_list,x) ) ->
      fct_count_fun opt_list x
  | Function ( _ , _ , Body ( _ , opt_list,x) ) ->
      fct_count_fun opt_list x
  | Function ( _ , _ , SimpleBody ( opt_list,x) ) ->
      fct_count_fun opt_list x

and fct_count_fun opt_list x =
  let (a,b) = fct_count_exprs_list opt_list in
  let (c,d) = fct_count_end x in
  (a+c,b+d)

and fct_count_end =function
    End_fun -> (0,1)
  | Eof_fun -> (1,0)

(* recursively extract function *)

and fct_extract exprs =
  let (a,b) = fct_extract_exprs_list exprs in
  let l = (fct_extract_r [] b) in
  a @ l

and fct_extract_r l fc =
  if fc =[] then l
  else
    let (c,d) = fct_extract_from_fun fc in
    fct_extract_r (c::l) d

(* extract last function *)

and fct_extract_exprs_list  = function
    [] ->  ([],[])
  | elt::elts ->
      let (a,b)= fct_extract_exprsep_list elt in
      if (b<>[]) then ([a],b)
      else
        let (c,d) = (fct_extract_exprs_list elts) in
        (a :: c,d)

and  fct_extract_exprsep_list  = function
    [] -> ([],[])
  | Exprsep(Command(MFunction (x)),sep) :: elts ->
      let (a,_) =  fct_extract_exprsep_list  elts in
      (a,[Exprsep(Command(MFunction (x)),sep)])
  | elt :: elts ->
      let (a,b) =  fct_extract_exprsep_list  elts in
      (elt::a,b)

(* extract from function *)

and fct_extract_from_fun = function
    [Exprsep(Command(MFunction (x)),sep)] ->
      let (a,b) = fct_extract_from_fun1 x in
      ([Exprsep(Command(MFunction (a)),sep)],b)
  | _ -> ([],[])

and fct_extract_from_fun1 = function
    FunctionNoRet ( identifier , Body ( param_list , opt_list, x ) ) ->
      let (a,b)= fct_extract_exprs_list opt_list in
      (FunctionNoRet ( identifier , Body ( param_list , a, x ) ),b)
  | FunctionNoRet ( identifier , SimpleBody ( opt_list,x) ) ->
      let (a,b)= fct_extract_exprs_list opt_list in
      (FunctionNoRet ( identifier , SimpleBody ( a ,x) ) ,b)
  | Function ( return_list , identifier , Body ( param_list , opt_list,x) ) ->
      let (a,b)= fct_extract_exprs_list opt_list in
      (Function ( return_list , identifier , Body ( param_list , a ,x) ),b)
  | Function ( return_list , identifier , SimpleBody ( opt_list,x) ) ->
      let (a,b)= fct_extract_exprs_list opt_list in
      (Function ( return_list , identifier , SimpleBody ( a ,x) ),b)


let mk_wcmd x = let (a,b,c)= x in
Expr(WordListCmd(a,b))::[Sep(c)]


%}

/* Tokens */

%token <string * (Mtlb_ast.wcmds list) * Mtlb_ast.sep > NEWLINE_WCMD
%token <string * (Mtlb_ast.wcmds list) * Mtlb_ast.sep > WCMD

/* MINUS and ADD can be unary MINUSW and ADDW are always binary  */
%token EQUAL COLON MINUS MINUSW ADD ADDW

/* logicals */
%token AND_AND OR_OR AND OR NOT

/* comparisons: LT LE EQ NE GE GT */
%token <Mtlb_ast.compare> COMPARE

/* multiply and like: STAR DOT_STAR */
%token <Mtlb_ast.stars> STARS
/* divide and like:  SLASH BSLASH DOT_SLASH DOT_BSLASH */
%token <Mtlb_ast.divs> DIVS

%token DOT_ADD DOT_MINUS
/* transposition: quote ' and transpose .' */
%token QUOTE TRANSPOSE
%token ADD_ADD MINUS_MINUS
%token POW DOT_POW

/*block, %comments and #comments */
%token <string>  COMMENTS PCOMMENT DCOMMENT
%token <string>  NUM IMAG_NUM
%token <string>  STRUCT_ELT
%token <string>  IDENT
/* all the ends */
%token END
/* double and single quote strings */
%token <string>  DQ_STRING SQ_STRING
%token FOR WHILE DO UNTIL IF ELSEIF ELSE SWITCH CASE OTHERWISE
%token BREAK CONTINUE FUNC_RET
%token UNWIND CLEANUP TRY CATCH
%token GLOBAL STATIC
%token COLONEQUAL

/* */
%token <string>  FUNCTION_HANDLE
%token <string>  PROPERTIES METHODS EVENTS ENUMERATION
%token <string>  METAQUERY
%token <string>  SUPERCLASSREF
%token <string>  GET SET

%token COMMA SEMICOLUMN NEWLINE NEWLINE_SEMICOLUMN NEWLINE_G
%token LPAREN RPAREN LBRACE RBRACE LBRACKET RBRACKET RBRACKET_EQUAL
%token END_OF_INPUT
%token FUNCTION CLASSDEF
%token EOF
%token ATMARK

%token <string> EQUAL_EXT
%token <string> RBRACKET_EQUAL_EXT
%token DOT
%token <string> DOTIDENT
%token UADD UMINUS UADD_ADD UMINUS_MINUS
%token SPACE

// Precedence and associativity.
%left SPACE
%right EQUAL_EXT
%left OR_OR
%left AND_AND
%left OR
%left AND
%left COMPARE // LT LE EQ NE GE GT
%left LSHIFT RSHIFT
%left COLON
%left MINUS MINUSW ADD ADDW DOT_ADD DOT_MINUS
%left STARS DIVS
%right NOT
%left POW DOT_POW QUOTE TRANSPOSE
%right ADD_ADD MINUS_MINUS
%nonassoc UADD_ADD UMINUS_MINUS
%nonassoc UADD UMINUS
%left LPAREN DOT DOTIDENT LBRACE

// Where to start.
%start ast
%type <Mtlb_ast.ast> ast

%%

ast : exprs1 EOF
  {
    let exprs = List.rev $1 in
    let (a,b) = (fct_count_exprs_list exprs) in
    (* Printf.printf "%%XXXXXXXXXXXXXX %d %d" a b; *)
    if ( a > 1 && b = 0) then
      Ast(fct_extract exprs)
    else
      Ast(exprs)
  }
| SPACE exprs1 EOF
    {
     let exprs = List.rev $2 in
     let (a,b) = (fct_count_exprs_list exprs) in
     if ( a > 1 && b = 0) then
       Ast(fct_extract exprs)
     else
       Ast(exprs)
   }

/* block expressions
 *  exprs1 is very similar to exprs but can be ended by END or be empty.
 * It is used in block (if, for, while,...).
 */

exprs1 : {[]}
  | lexpr3 sep1 { [(mk_expr_list ($2 @ $1))] }
  | lexpr3     { [(mk_expr_list (Sep(Newline) :: $1))] }
  | sep1 lexpr3 { [(mk_expr_list (Sep(Newline) :: $2))] }
  | sep1 lexpr3 sep1 { [(mk_expr_list ($3 @ $2))] }
  | exprs2             { $1 }
  | exprs2 lexpr3 sep1 { (mk_expr_list ($3 @ $2))     :: $1}
  | exprs2 lexpr3      { (mk_expr_list (Sep(Newline) :: $2))::$1}
;

exprs2 : lsep    { $1}
  | lexpr2     { $1 }
  | exprs2 lexpr2  { $2 @ $1 }
;

lexpr2 :  sep1 lsep       {  ($2) }
  | lexpr3 lsep           {  ($2) @ [(mk_expr_list (Sep(Newline) :: $1))] }
  | lexpr3 sep1 lsep      {  ($3) @ [(mk_expr_list ($2 @ $1))]}
  | sep1 lexpr3 lsep      {  ($3) @ [(mk_expr_list (Sep(Newline) :: $2))]}
  | sep1 lexpr3 sep1 lsep {  ($4) @ [(mk_expr_list ($3 @ $2))]}
;

lexpr3:
  | expr                   { [$1] }
  | expr1                  { [$1] }
  | WCMD                   { (mk_wcmd $1 )  }
  | lexpr3 WCMD            { (mk_wcmd $2 ) @ $1 }
  | lexpr3 sep1 expr       { $3 :: ($2 @ $1) }
  | lexpr3 sep1 expr1      { $3 :: ($2 @ $1) }
  | lexpr3 sep1 WCMD       { let (a,b,_)= $3 in
                                 Expr(WordListCmd(a,b)) :: ($2 @ $1) }
  | lexpr3 expr1           { $2 :: Sep(Sep_None) :: $1 }
;

/*
 * separateurs
 */

sep1 : COMMA             { [Sep(Comma)] }
  | SEMICOLUMN           { [Sep(Semi)]  }
  | sep1 COMMA           { $1 }
  | sep1 SEMICOLUMN      { $1 }
;

lsep : NEWLINE {  [] }
  | NEWLINE_WCMD { let (a,b,_) = $1 in [[Exprsep(WordListCmd(a,b),Newline)]] }
  | lsep NEWLINE { $1 }
  | lsep NEWLINE_WCMD
      {
        let (a,b,_) = $2 in
        [Exprsep(WordListCmd(a,b),Newline)]:: $1
      }
;

/* a line expression : ie a list of expression separated by comma semicolum
 * and possibly ended by a comment
 */

expr1          :  PCOMMENT  { Expr(Pcomments($1)) }
               |  DCOMMENT  { Expr(Dcomments($1)) }
;

expr            : expression        { Expr(Expression($1)) }
                | command           { Expr(Command($1)) }
//XXXX                | word_list_cmd     { Expr($1)}
                | COMMENTS          { Expr(Comments($1)) }
;

/*
 * Expressions
 */

identifier      : IDENT                  { $1; }
;

superclass_identifier : SUPERCLASSREF    { $1 }
;

meta_identifier : METAQUERY  { $1 }
;

string          : DQ_STRING  { ConstantString("DQ", $1) }
                | SQ_STRING  { ConstantString("SQ", $1) }
;

constant        : NUM        { Constant ("NUM", $1) }
                | IMAG_NUM   { Constant ("IMAG_NUM", $1) }
                | string     { String($1) }
;

/* matrix or cell expressions */

matrix          : LBRACKET mexprs1 RBRACKET { PexpMatrix(List.rev $2) }

cell            : LBRACE mexprs1 RBRACE { PexpCell(List.rev $2) }

mexprs1 : {[]}
  | mexpr3 sep2 { [mk_expr_list (Sep($2) :: $1)] }
  | mexpr3     { [mk_expr_list (Sep(Newline) :: $1)] }
  | sep2 mexpr3 { [mk_expr_list (Sep(Newline) :: $2)] }
  | sep2 mexpr3 sep2 { [mk_expr_list (Sep($3) :: $2)] }
  | mexprs2 { $1 }
  | mexprs2 mexpr3 sep2 { mk_expr_list (Sep($3) :: $2) ::$1}
  | mexprs2 mexpr3  { mk_expr_list (Sep(Newline) :: $2) ::$1 }

mexprs2 : lsep1    { [] }
  | mexpr2     { [($1)] }
  | mexprs2 mexpr2  { $2 :: $1 }
;

mexpr2 :  sep2 lsep1     { []}
  | mexpr3 lsep1  { mk_expr_list (Sep($2) :: $1) }
  | sep2 mexpr3 lsep1  { mk_expr_list (Sep($3) :: $2) }
  | mexpr3 sep2 lsep1  { mk_expr_list (Sep($2) :: $1) }
  | sep2 mexpr3 sep2 lsep1  { mk_expr_list (Sep($3) :: $2) }
;

mexpr3:
  | mexpr               { [$1] }
  | expr1              { [$1] }
  | mexpr3 msep1 mexpr     { $3 :: Sep($2) :: $1 }
  | mexpr3 msep1 expr1    { $3 :: Sep($2) :: $1 }
  | mexpr3 expr1         { $2 :: Sep(Sep_None) :: $1 }

mexpr           : zexpression       { Expr(Expression($1)) }
                | COMMENTS          { Expr(Comments($1)) }
;

msep1           : COMMA          { Comma }
        | SEMICOLUMN     { Semi }
;

lsep1 : NEWLINE { Newline }
        | NEWLINE_SEMICOLUMN { Newline }
        | lsep1 NEWLINE { Newline }
        | lsep1 NEWLINE  NEWLINE_SEMICOLUMN { Newline }

sep2 : COMMA       { Comma }
   | SEMICOLUMN     { Semi }
   | sep2 COMMA     { $1 }
   | sep2 SEMICOLUMN{ $1 }


/* */

/*  ( exp, exp, exp,... ) with optional newlines between exps
 *  this is an octave extension to authorize newlines
 */

paren_arg_list  : parg         { $1 }
                | paren_arg_list opt_oper_sep COMMA opt_oper_sep parg { $1 @ $5 }

parg            : zexpression     { [ArgExpression $1] }
                | COLON            { [ArgColon] }
;

primary_expr    : identifier                { PexpIdentifier $1 }
                | constant                  { PexpConstant $1 }
                | ATMARK identifier         { PexpFcnHandle $2 }
                | matrix                    { $1 }
                | cell                      { $1 }
                | meta_identifier           { PexpMetaIdentifier $1 }
                | superclass_identifier     { PexpSuperIdentifier $1 }
                | LPAREN zexpression RPAREN { PexpExpression $2 }
;

oper_expr       : primary_expr                  { PrimaryExpr $1 }
                | oper_expr ADD_ADD        %prec UADD_ADD  { PostfixOp ("++", $1); }
                | oper_expr MINUS_MINUS    %prec UMINUS_MINUS  { PostfixOp ("--", $1); }
                | oper_expr LPAREN RPAREN        { IndexExpr ($1, [] , "(",")" ); }
                | oper_expr LPAREN paren_arg_list RPAREN   { IndexExpr ($1, $3, "(",")" ); }
                | oper_expr LBRACE RBRACE            { IndexExpr ($1, [] , "{","}"); }
                | oper_expr LBRACE paren_arg_list RBRACE   { IndexExpr ($1, $3, "{","}"); }
                | oper_expr QUOTE                    { PostfixOp ("'", $1); }
                | oper_expr TRANSPOSE                { PostfixOp (".'", $1); }
                | oper_expr DOTIDENT                 { IndirectRefU ($1,$2); }
                | oper_expr DOT LPAREN zexpression RPAREN { IndirectRef ($1, $4); }
                | ADD_ADD oper_expr %prec  UADD_ADD  { PrefixOpUnary ("++", $2); }
                | MINUS_MINUS oper_expr %prec UMINUS_MINUS  { PrefixOpUnary ("--", $2); }
                | NOT oper_expr                      { PrefixOpUnary ("!", $2); }
                | ADD oper_expr %prec UADD           { PrefixOpUnary ("+", $2); }
                | ADDW oper_expr %prec UADD          { PrefixOpUnary ("+", $2); }
                | MINUS oper_expr %prec UMINUS       { PrefixOpUnary ("-", $2); }
                | MINUSW oper_expr %prec UMINUS      { PrefixOpUnary ("-", $2); }
                | oper_expr POW oper_expr            { BinaryOp ("^", $1,  $3); }
                | oper_expr DOT_POW oper_expr        { BinaryOp (".^", $1,  $3); }
                | oper_expr ADD oper_expr            { BinaryOp ("+", $1,  $3); }
                | oper_expr ADDW oper_expr            { BinaryOp ("+", $1,  $3); }
                | oper_expr DOT_ADD oper_expr        { BinaryOp (".+", $1,  $3); }
                | oper_expr MINUS oper_expr          { BinaryOp ("-", $1,  $3); }
                | oper_expr MINUSW oper_expr            { BinaryOp ("-", $1,  $3); }
                | oper_expr DOT_MINUS oper_expr      { BinaryOp (".-", $1,  $3); }
                | oper_expr STARS oper_expr           { Op_stars ($2, $1,  $3); }
                | oper_expr DIVS oper_expr           { Op_divs ($2, $1,  $3); }
;

colon_expr     :  oper_expr  { [$1] }
                | oper_expr COLON oper_expr  { $3 :: [$1] }
                | oper_expr COLON oper_expr COLON  oper_expr { $5:: $3 :: [$1] }

;

simple_expr     : colon_expr  { ColonExpr(List.rev $1) }
                | simple_expr LSHIFT simple_expr    { SexpBinaryOp ("<<", $1,  $3); }
                | simple_expr RSHIFT simple_expr    { SexpBinaryOp (">>", $1,  $3); }
                | simple_expr COMPARE simple_expr   { Op_compare($2, $1,  $3); }
                | simple_expr AND simple_expr       { SexpBinaryOp ("&", $1,  $3); }
                | simple_expr OR simple_expr        { SexpBinaryOp ("|", $1,  $3); }
                | simple_expr AND_AND simple_expr   { BooleanOp ("&&", $1, $3); }
                | simple_expr OR_OR simple_expr     { BooleanOp ("||", $1, $3); }
;

assign_expr     : simple_expr EQUAL expression     { Assign("=",LhsSimple($1), $3) }
        | LBRACKET mexpr3 RBRACKET_EQUAL expression
            {
             let l = (mk_expr_list (Sep(Newline) :: $2)) in
             Assign("=",LhsArgs(l), $4)
           }

assign_ext_expr : simple_expr EQUAL_EXT expression { Assign($2,LhsSimple($1),$3) }
        | LBRACKET mexpr3 RBRACKET_EQUAL_EXT expression
            {
             let l = (mk_expr_list (Sep(Newline) :: $2)) in
              Assign($3,LhsArgs(l), $4)
            }

expression      : simple_expr                   { SimpleExpr $1 }
                | assign_expr                   { AssignExpr $1 }
                | assign_ext_expr               { AssignExpr $1 }
                | ATMARK param_list SPACE expression  { AnonFcnHandle($2,$4) }
                | ATMARK param_list COMMA expression  { AnonFcnHandle($2,$4) }
                | ATMARK param_list SEMICOLUMN expression  { AnonFcnHandle($2,$4) }
                | ATMARK param_list expression  { AnonFcnHandle($2,$3) }


/* special expression which can contain end
 */

zprimary_expr   : identifier               { PexpIdentifier $1 }
        | END                      { PexpIdentifier "end" }
                | constant                 { PexpConstant $1 }
                | ATMARK identifier        { PexpFcnHandle $2 }
                | matrix                   { $1 }
                | cell                     { $1 }
                | meta_identifier          { PexpMetaIdentifier $1 }
                | superclass_identifier    { PexpSuperIdentifier $1 }
                | LPAREN zexpression RPAREN { PexpExpression $2 }
;

zoper_expr      : zprimary_expr                   { PrimaryExpr $1 }
                | zoper_expr  ADD_ADD          %prec UADD_ADD     { PostfixOp ("++", $1); }
                | zoper_expr  MINUS_MINUS      %prec UMINUS_MINUS { PostfixOp ("--", $1); }
                | zoper_expr  LPAREN RPAREN        { IndexExpr ($1, [] , "(",")" ); }
                | zoper_expr  LPAREN paren_arg_list RPAREN    { IndexExpr ($1, $3, "(",")" ); }
                | zoper_expr  LBRACE RBRACE            { IndexExpr ($1, [] , "{","}"); }
                | zoper_expr  LBRACE paren_arg_list RBRACE     { IndexExpr ($1, $3, "{","}"); }
                | zoper_expr  QUOTE                    { PostfixOp ("'", $1); }
                | zoper_expr  TRANSPOSE                  { PostfixOp (".'", $1); }
                | zoper_expr  DOTIDENT            { IndirectRefU ($1,$2); }
                | zoper_expr  DOT LPAREN zexpression RPAREN  { IndirectRef ($1, $4); }
                | ADD_ADD  zoper_expr  %prec UADD_ADD      { PrefixOpUnary ("++", $2); }
                | MINUS_MINUS  zoper_expr  %prec UMINUS_MINUS  { PrefixOpUnary ("--", $2); }
                | NOT  zoper_expr         { PrefixOpUnary ("!", $2); }

                | ADD  zoper_expr %prec UADD          { PrefixOpUnary ("+", $2); }
                | ADDW zoper_expr %prec UADD          { PrefixOpUnary ("+", $2); }

                | MINUS  zoper_expr %prec UMINUS          { PrefixOpUnary ("-", $2); }
                | MINUSW zoper_expr %prec UMINUS          { PrefixOpUnary ("-", $2); }

                | zoper_expr  POW   zoper_expr { BinaryOp ("^", $1,  $3); }
                | zoper_expr  DOT_POW  zoper_expr       { BinaryOp (".^", $1,  $3); }

                | zoper_expr ADD  zoper_expr           { BinaryOp ("+", $1,  $3); }
                | zoper_expr ADDW  zoper_expr          { BinaryOp ("+", $1,  $3); }

                | zoper_expr MINUS  zoper_expr           { BinaryOp ("-", $1,  $3); }
                | zoper_expr MINUSW  zoper_expr          { BinaryOp ("-", $1,  $3); }

                | zoper_expr  STARS   zoper_expr        { Op_stars ($2, $1,  $3 ); }
                | zoper_expr  DIVS   zoper_expr        { Op_divs ($2, $1,  $3 ); }
                | zoper_expr  DOT_ADD  zoper_expr      { BinaryOp (".+", $1,  $3); }
                | zoper_expr  DOT_MINUS  zoper_expr    { BinaryOp (".-", $1,  $3); }
;

zcolon_expr     : zoper_expr  { [$1] }
                | zcolon_expr COLON zoper_expr  { $3 :: $1 }
;

zsimple_expr     : zcolon_expr  { ColonExpr(List.rev $1) }
                | zsimple_expr  LSHIFT  zsimple_expr   { SexpBinaryOp ("<<", $1,  $3); }
                | zsimple_expr  RSHIFT  zsimple_expr   { SexpBinaryOp (">>", $1,  $3); }
                | zsimple_expr  COMPARE  zsimple_expr  { Op_compare($2, $1,  $3); }
                | zsimple_expr  AND  zsimple_expr      { SexpBinaryOp ("&", $1,  $3); }
                | zsimple_expr  OR  zsimple_expr       { SexpBinaryOp ("|", $1,  $3); }
                | zsimple_expr  AND_AND  zsimple_expr  { BooleanOp ("&&", $1, $3); }
                | zsimple_expr  OR_OR zsimple_expr    { BooleanOp ("||", $1, $3); }
;

zassign_expr     : zsimple_expr EQUAL zexpression     { Assign("=",LhsSimple($1), $3) }
        | LBRACKET mexpr3 RBRACKET_EQUAL zexpression
            {
               let l = (mk_expr_list (Sep(Newline) :: $2)) in
               Assign("=",LhsArgs(l), $4)
             }

zassign_ext_expr : zsimple_expr EQUAL_EXT zexpression { Assign($2,LhsSimple($1),$3) }
        | LBRACKET mexpr3 RBRACKET_EQUAL_EXT zexpression
            {
               let l = (mk_expr_list (Sep(Newline) :: $2)) in
              Assign($3,LhsArgs(l), $4)
            }

zexpression     : zsimple_expr                   { SimpleExpr $1 }
                | zassign_expr                   { AssignExpr $1 }
                | zassign_ext_expr               { AssignExpr $1 }
                | ATMARK param_list SPACE zexpression  { AnonFcnHandle($2,$4) }
                | ATMARK param_list COMMA zexpression  { AnonFcnHandle($2,$4) }
                | ATMARK param_list SEMICOLUMN zexpression  { AnonFcnHandle($2,$4) }
                | ATMARK param_list zexpression  { AnonFcnHandle($2,$3) }
;

/*  Word-list command, ugly matlab stuff (not finished)  */

/*
word_list_cmd   : identifier SPACE word_list
                  { WordListCmd($1,List.rev $3); }
;
word_list       : identifier           { [$1] }
                | word_list SPACE identifier { $3 :: $1 }
;

*/

/* commands  */

command         : declaration                 { Declaration $1 }
        | if_command                  { $1; }
                | switch_command              { $1; }
                | loop_command                { LoopCommand $1 }
                | jump_command                { JumpCommand $1 }
                | except_command              { ExceptCommand $1 }
                | mfunction                   { MFunction $1 }
;

/* Declarations */

declaration     : GLOBAL decl1         { Global(List.rev $2) }
                | STATIC decl1         { Static(List.rev $2) }
;

decl1           : identifier          { [Declare($1)] }
                | identifier EQUAL simple_expr { [DeclareSet($1,SimpleExpr $3)] }
                | decl1 SPACE identifier    { Declare($3) :: $1 }
                | decl1 SPACE identifier EQUAL simple_expr { DeclareSet($3,SimpleExpr $5) :: $1 }
;


/*  switch  */

switch_command  : SWITCH expression END  { Switch($2,Cases([])) }
        | SWITCH expression case_list END { Switch($2,$3) }
        | SWITCH expression switch_comments case_list END
            { Switch($2,$4) }

/*  XXXXX should be kept after parsing  */

switch_comments         :
        | COMMA                 { "," }
                | SEMICOLUMN            { ";" }
                | NEWLINE               { "\n" }
        | expr1                 { " " }
                | switch_comments COMMA             { "," }
                | switch_comments SEMICOLUMN        { ";" }
                | switch_comments NEWLINE           { "\n" }
                | switch_comments expr1             { "\n" }
;

case_list       : default_case                  { DefaultCase $1 }
                | case_list1                    { Cases(List.rev $1) }
                | case_list1 default_case       { CasesOther(List.rev($1),$2) }
;

case_list1      : switch_case                   { [$1] }
                | case_list1 switch_case        { $2 :: $1 }
;

switch_case     : CASE exprs1
                    {
             let (co,expr,rest) = Mtlb_ast_funs.exprseps_list_expr_split true [] [] []
         (List.rev $2) in
             Case(co,[expr],rest)
           }
        | CASE expression SPACE  exprs1
            {
             Case([],[[Exprsep(Expression($2),Newline)]],$4)
           }
;

default_case    : OTHERWISE exprs1 { Otherwize(List.rev $2) }
;

/* If command */

if_command      : IF if_cmd_list END           { IfCommand($2) }
;

if_cmd_list     : if_cmd_list1                 { IfCmd(List.rev $1) }
                | if_cmd_list1 else_clause     { IfCmdWithElse(List.rev $1,$2) }
;

if_cmd_list1    : exprs1
                {
          let (co,expr,rest) = Mtlb_ast_funs.exprseps_list_expr_split true [] [] []
              (List.rev $1) in
          [If(co,[expr],rest)]
        }
                | expression SPACE exprs1
        {
         (* ici expression ne peut être un commentaire *)
         [If([],[[Exprsep(Expression($1),Newline)]],$3)]
                  }
                | if_cmd_list1 elseif_clause                   { $2 :: $1 }
;

elseif_clause   : ELSEIF expression SPACE exprs1
                {
         let (co,expr,rest) = Mtlb_ast_funs.exprseps_list_expr_split true [] [] []
             (List.rev $4) in
         ElseIf(co,[expr],rest)
               }
                | ELSEIF exprs1  /* XXXXX */
          {
           let (co,expr,rest) = Mtlb_ast_funs.exprseps_list_expr_split true [] [] []
               (List.rev $2) in
           ElseIf(co,[expr],rest)
         }

else_clause     : ELSE exprs1   { Else(List.rev $2); }
;

/* for loops */

loop_command    : WHILE exprs1 END
              {
                let (co,expr,rest) = Mtlb_ast_funs.exprseps_list_expr_split true [] [] []
                    (List.rev $2) in
        WhileCommand(co,[expr],rest)
              }
              | WHILE expression SPACE exprs1 END
          {
           (* ici expression ne peut être un commentaire *)
           WhileCommand([],[[Exprsep(Expression($2),Newline)]],$4)
                   }
             | DO exprs1 UNTIL expression     { DoUntilCommand(List.rev $2, $4)  }
             | FOR exprs1 END
             {
              let (co,assign,rest) = Mtlb_ast_funs.exprseps_list_assign_split true [] [] []
          (List.rev $2) in
              ForCommand(co,[assign],rest)  (* XXXX *)
             }
             | FOR expression SPACE exprs1 END
         {
          (* ici expression ne peut être un commentaire *)
          ForCommand([],[[Exprsep(Expression($2),Newline)]],$4)
                  }

/* jumps */

jump_command    : BREAK            { Break }
                | CONTINUE         { Continue }
                | FUNC_RET         { FReturn }
;

/* Exceptions */

except_command  : UNWIND exprs1 CLEANUP exprs1 END
                  {  UnwindCommand (List.rev $2,List.rev $4) }
                | TRY exprs1 CATCH exprs1 END
                  {  TryCatchCommand (List.rev $2,List.rev $4) }
                | TRY exprs1 END
                  {  TryCommand(List.rev $2) }
;

/* function parameters */

param_list      : LPAREN param_list1 RPAREN  {$2 }

param_list1     : // empty
                 { EmptyParamList; }
                | param_list2 { ParamList(List.rev $1) }
;

param_list2     : identifier opt_oper_sep         { [Declare($1)] }
                | identifier EQUAL simple_expr opt_oper_sep { [DeclareSet($1,SimpleExpr $3)] }
                | param_list2 COMMA opt_oper_sep identifier    { Declare($4) :: $1 }
                | param_list2 COMMA opt_oper_sep identifier EQUAL simple_expr
             { DeclareSet($4,SimpleExpr $6) ::$1 }
;

/* returned values by a function (return_list in function return_list=f(...) )
 */

return_list     : identifier EQUAL { Return([$1])  }
                | LBRACKET return_list1 RBRACKET_EQUAL { Return(List.rev $2) }
;

return_list1    : { [] } // empty
        | identifier { [$1] }
                | return_list1 COMMA identifier { $3 :: $1 }
;


/* function ... endfunction  */

mfunction       : FUNCTION fcn_name function2             { FunctionNoRet($2,$3) }
                | FUNCTION return_list fcn_name function2 { Function($2,$3,$4)  }
;

fcn_name        : identifier { $1 }
                | GET DOT identifier { $3 }
                | SET DOT identifier { $3 }
;

function2      :  LPAREN param_list1 RPAREN exprs1 endfun   { Body($2,List.rev $4,$5); }
        | fsep exprs1 endfun     { SimpleBody(List.rev $2,$3); }
;

fsep             : COMMA                { "," }
                 | SEMICOLUMN            { ";" }
                 | NEWLINE               { "\n" }
                 | PCOMMENT              { "\n" } //(* XXX le garder *)
                 | DCOMMENT              { "\n" } //(* XXX le garder *)
;

/* function can be ended by EOF */

endfun         : END { End_fun }
        | EOF { Eof_fun }

/* misc */

opt_oper_sep    : // empty
                  { "void" }
                | NEWLINE                { "\n" }
;


%%

