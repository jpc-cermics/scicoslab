(***********************************************************************)
(***********************************************************************)

type parsing = | ParsingMtlb;;

(* Abstract syntax tree produced by parsing *)

type ast = Ast of exprs list

and exprs = exprsep list 

and exprsep    =  Exprsep of expr * sep 
  
and expr_or_sep =  Expr of expr | Sep of sep 

and sep  =  Comma | Newline | Semi | Sep_None 

and expr = 
    Expression of expression 
  | Command of command 
  | WordListCmd of identifier * word_list 
  | Comments of string 
  | Pcomments of string 
  | Dcomments of string 

and word_list = wcmds list 

and xstring = ConstantString of string * string 

and expression = 
    SimpleExpr of simple_expr 
  | AssignExpr of assign_expr
  | AnonFcnHandle of param_list * expression

and command = 
    Declaration of declaration 
  | Switch of expression * case_list 
  | IfCommand of if_command
  | LoopCommand of loop_command 
  | JumpCommand of jump_command 
  | ExceptCommand of except_command
  | SciptFile of opt_list 
  | MFunction of mfunction 

and jump_command = Break | FReturn | Continue 

and primary_expr = 
    PexpIdentifier of identifier 
  | PexpConstant of constant 
  | PexpFcnHandle of identifier
  | PexpMatrix of exprs list
  | PexpCell of  exprs list
  | PexpMetaIdentifier of meta_identifier	
  | PexpSuperIdentifier of superclass_identifier
  | PexpExpression of expression 

and identifier = string 
and meta_identifier = string 
and superclass_identifier = string 

and arg_list =   arg list 

and arg = 
   | ArgExpression of expression 
   | ArgColon 
   | ArgTilde

and oper_expr = 
    PrimaryExpr of primary_expr
  | PostfixOp of string * oper_expr 
  | IndexExpr of oper_expr * arg_list * string * string
  | IndirectRef of oper_expr * expression 
  | IndirectRefU of oper_expr * identifier
  | PrefixOpUnary of string * oper_expr 
  | BinaryOp of string * oper_expr * oper_expr
  | Op_stars of stars * oper_expr * oper_expr
  | Op_divs  of divs * oper_expr * oper_expr

and simple_expr =
    ColonExpr of oper_expr list 
  | Op_compare of compare  * simple_expr *  simple_expr 
  | SexpBinaryOp of string  * simple_expr *  simple_expr 
  | BooleanOp of string * simple_expr *  simple_expr

and constant = 
  | Constant of string * string 
  | String of xstring 

and matrix = 
    EmptyMatrix 
  | Matrix of cell_or_matrix_row list 

and cells = 
    EmptyCells 
  | Cells of  cell_or_matrix_row list 

and cell_or_matrix_row = arg_list 

and fcn_handle = FcnHandle of string 

and param_list =
    EmptyParamList 
  | ParamList of decl2 list

and assign_lhs = 
    LhsSimple of simple_expr 
  | LhsArgs of exprs

and assign_expr = Assign of string * assign_lhs * expression

and declaration = 
    Global of decl2 list 
  | Static of decl2 list 

and decl2 = 
   Declare of identifier 
  | DeclareSet of identifier * expression 
  | MagicTilde 

(* switch statement *) 

and case_list = 
    Nocase 
    | DefaultCase of default_case
    | Cases of switch_case list 
    | CasesOther of (switch_case list ) * default_case 

and switch_case = Case of opt_list * opt_list * opt_list

and default_case = Otherwize of opt_list 

and opt_list = exprs list 

(* if *) 

and if_command  = 
    IfCmd of if_cmd list 
  | IfCmdWithElse of ( if_cmd list) * else_clause 

and if_cmd = 
    If of     opt_list * opt_list * opt_list 
  | ElseIf of opt_list * opt_list * opt_list 

and else_clause = Else of opt_list 
    
(* loop *) 

and loop_command  = 
    WhileCommand of opt_list * opt_list * opt_list 
  |  DoUntilCommand of opt_list * expression
  |  ForCommand of opt_list * opt_list * opt_list 

(* exceptions *) 

and except_command = 
    UnwindCommand of opt_list * opt_list 
  | TryCatchCommand of opt_list * opt_list 
  | TryCommand of opt_list


and mfunction = 
    FunctionNoRet of identifier * body 
  | Function of return_list * identifier * body 

and body = 
    Body of param_list * opt_list * endfun 
  | SimpleBody of opt_list * endfun 

and endfun = End_fun | Eof_fun 

and return_list = 
    EmptyReturn 
   | Return of identifier list 

and op_compare =  Lt | Le | Eq | Ne | Ge | Gt
    
and compare = op_compare * string 

and op_stars  = Star | Dot_star

and op_divs  =  Slash | Bslash | Dot_slash | Dot_bslash

and stars  = op_stars * string 

and divs   = op_divs * string 

and wcmds  = SQ of string | DQ of string 


