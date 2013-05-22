(***********************************************************************)
(* Pretty printer for Matlab syntax: J.Ph Chancelier 2012              *)
(***********************************************************************)

open Myformat;;
open Mtlb_ast;;

(* Misc *)

let rec print_ast1 ppf = function 
    Ast(exprs) -> fprintf ppf "@[<v>@,%a@]@." print_exprs_list exprs;

(* multi line *) 

and  print_exprs_list ppf = function 
    [] -> () 
  | elt::elts -> 
      fprintf ppf "@[<h>%a@]" print_exprsep_list elt;
      List.iter (function arg -> fprintf ppf "@,@[<h>%a@]" 
	  print_exprsep_list arg) elts
	
and  print_exprsep_list ppf arg =
  print_exprsep_list_1 ppf [] arg 

(* expression on the same line *) 

and print_exprsep_list_1 ppf last = function 
    [] -> () 
  | elt:: elts -> 
      let last1 = print_exprsep_1 ppf last elt in 
      print_exprsep_list_1 ppf [last1] elts 
	
and print_exprsep_1 ppf last = function 
    Exprsep(x,sep) -> 
      if (last = [Semi]) then 
	(* here we can ask for a cut after ; *)
	fprintf ppf "@,%a%a" print_expr x print_sep sep
      else
	fprintf ppf "%a%a" print_expr x print_sep sep;
      sep

and print_sep ppf = function 
  Comma -> fprintf ppf "%s" ",";
  | Newline -> fprintf ppf "%s" ""; 
  | Semi -> fprintf ppf ";";
  | Sep_None -> fprintf ppf "%s" "";

(* list of Expr or Sep *) 

and print_expr_or_sep_list ppf = function 
    [] -> () 
  | Sep(x) :: _ ->  fprintf ppf "[%a]" print_sep x
  | Expr(x) :: _ -> fprintf ppf "[%a]" print_expr x

(* expressions *) 

and print_expr ppf = function 
    Expression(exp) -> fprintf ppf "%a" print_expression exp;
  | Command(cmd) -> fprintf ppf "%a" print_command cmd;
  | WordListCmd(identifier,word_list) ->
      fprintf ppf "%a(%a)" print_identifier identifier 
	print_word_list word_list
  | Comments(string) -> fprintf ppf "%s" string
  | Pcomments(string) -> fprintf ppf "%s" string
  | Dcomments(string) -> fprintf ppf "%s" string

and print_word_list ppf = function
  | [] -> ()
  | arg :: args ->
      print_word ppf arg;
      List.iter (function arg -> fprintf ppf ", %a" print_word arg) args

and print_word ppf = function 
    SQ(x) ->   fprintf ppf "'%s'" x (* print_xstring ppf x *)
  | DQ(x)  ->   fprintf ppf "\"%s\"" x (* print_xstring ppf x *)

(* xxx  *) 

and print_xstring ppf = function 
    ConstantString("DQ",y) -> 
      fprintf ppf "\"" ;
      String.iter (function arg -> print_dq_char ppf arg) y ;
      fprintf ppf "\"" ;
  | ConstantString(_,y) -> 
      fprintf ppf "\'" ;
      String.iter (function arg -> print_sq_char ppf arg) y ;
      fprintf ppf "\'" ;
      
and print_dq_char ppf = function 
  |  x   -> fprintf ppf "%c" x

and print_sq_char ppf = function 
  |  x   -> fprintf ppf "%c" x

and print_expression ppf = function 
    SimpleExpr(simple_expr) -> 
      (* we can use m or h *) 
      if ( pp_get_m ppf () = true ) then 
	fprintf ppf "@[<m>%a@]" print_simple_expr simple_expr
      else 
	fprintf ppf "@[<h>ZZ%a@]" print_simple_expr simple_expr
  | AssignExpr ( assign_expr) ->  print_assign_expr ppf assign_expr;
  | AnonFcnHandle ( param_list, statement ) -> 
      fprintf ppf "@@%a %a" 
	print_param_list param_list print_expression statement;

and print_command ppf = function 
    Declaration ( declaration ) -> fprintf ppf "%a" print_declaration declaration
  | Switch ( expression , case_list ) ->
      fprintf ppf "@[<v>@[<v 2>switch %a@,%a@]@,endswitch@]"
	print_expression expression print_case_list case_list
  | IfCommand ( if_command) -> print_if_command ppf if_command
  | LoopCommand ( loop_command ) -> print_loop_command ppf loop_command;
  | JumpCommand ( jump_command ) -> print_jump_command ppf jump_command; 
  | ExceptCommand ( except_command) -> 
      fprintf ppf "%a" print_except_command except_command; 
  | SciptFile ( _ ) -> ()
  | MFunction ( mfunction ) -> print_mfunction ppf mfunction;

and print_jump_command ppf = function
    Break -> fprintf ppf "%s" "break"
  | FReturn  -> fprintf ppf "%s" "return"
  | Continue  -> fprintf ppf "%s" "continue"

and print_primary_expr ppf = function 
    PexpIdentifier ( identifier ) -> print_identifier ppf identifier;
  | PexpConstant ( constant ) ->   print_constant ppf constant;
  | PexpFcnHandle ( fcn_handle ) -> fprintf ppf "@@%a" print_identifier fcn_handle;
  | PexpMatrix ( matrix ) ->
      if (check_matrix_isrow matrix) then 
	( print_rowmat ppf matrix )
      else
	if ( check_exprs_list matrix) then
	  (* add an extra line-break at the end before closing the matrix 
	     if last matrix row is ended by a comment *)
	  fprintf ppf "@[<h>[@[<v>%a@,]@]@]" print_exprs_list matrix
	else
	  fprintf ppf "@[<h>[@[<v>%a@]]@]" print_exprs_list matrix
  | PexpCell ( cells) ->  
      if ( check_exprs_list cells) then
	fprintf ppf "@[<h>{@[<v>%a@,}@]@]" print_exprs_list cells
      else
	fprintf ppf "@[<h>{@[<v>%a@]}@]" print_exprs_list cells
  | PexpMetaIdentifier ( meta_identifier	) -> fprintf ppf "%s" meta_identifier
  | PexpSuperIdentifier ( superclass_identifier) -> fprintf ppf "%s"  superclass_identifier
  | PexpExpression ( expression ) -> 
      (* we can print expression inside parentheses with continuation on matlab or just newline on octave *) 
      fprintf ppf "(%a)"  print_expression expression;
      
and print_identifier ppf = function 
    x -> fprintf ppf "%s" x

and print_arg_list ppf = function
  | [] -> ()
  | arg :: args ->
    print_arg ppf arg;
    List.iter (function arg -> fprintf ppf ", %a" print_arg arg) args

and print_arg ppf = function 
  | ArgExpression ( expression ) -> print_expression ppf expression;
  | ArgColon -> fprintf ppf  ":"
  | ArgTilde ->  fprintf ppf  "~"

and print_oper_expr ppf = function 
    PrimaryExpr ( primary_expr) -> print_primary_expr ppf primary_expr;
  | PostfixOp ( string , oper_expr ) -> 
      fprintf ppf "%a%s" print_oper_expr oper_expr string 
  | IndexExpr ( oper_expr , arg_list , string1, string2 ) ->
      (* using a matlab box *)
      fprintf ppf "%a@[<m 2>%s%a%s@]" print_oper_expr oper_expr 
	string1 print_arg_list arg_list string2
  | IndirectRef ( oper_expr , expression ) ->
      fprintf ppf ("%a.(%a)") print_oper_expr oper_expr print_expression expression;
  | IndirectRefU ( oper_expr,identifier ) -> 
      fprintf ppf ("%a.%a") print_oper_expr oper_expr print_identifier identifier;
  | PrefixOpUnary ( string , oper_expr ) -> 
      fprintf ppf "%s%a" string print_oper_expr oper_expr
  | BinaryOp ( string , oper_expr , oper_expr1) ->
      fprintf ppf ("%a %s@, %a") print_oper_expr oper_expr string 
	print_oper_expr oper_expr1;
  | Op_stars (stars , oper_expr , oper_expr1) ->
      fprintf ppf ("%a %a@, %a") print_oper_expr oper_expr 
	print_stars stars 
	print_oper_expr oper_expr1;
  | Op_divs  (divs , oper_expr , oper_expr1) ->
      fprintf ppf ("%a %a@, %a") print_oper_expr oper_expr 
	print_divs divs
	print_oper_expr oper_expr1;

and print_stars ppf = function 
    (Star, _ ) -> fprintf ppf "*";
  | (Dot_star, _ ) -> fprintf ppf " .*"

and print_divs  ppf = function 
  | (Slash, _ ) -> fprintf ppf "/"
  | (Bslash, _ ) -> fprintf ppf "\\"
  | (Dot_slash, _ ) -> fprintf ppf " ./"
  | (Dot_bslash, _ ) -> fprintf ppf " .\\"

and print_simple_expr ppf = function
    ColonExpr ( oper_expr_list ) -> print_colon_list ppf oper_expr_list;
  | SexpBinaryOp ( string , simple_expr ,  simple_expr2 ) -> 
      fprintf ppf "%a %s@, %a" 
	print_simple_expr simple_expr string print_simple_expr simple_expr2
  | Op_compare ( compare , simple_expr ,  simple_expr2 )  -> 
      fprintf ppf "%a @,%a %a" 
	print_simple_expr simple_expr print_compare compare print_simple_expr simple_expr2
  | BooleanOp ( string , simple_expr ,  simple_expr2) -> 
      fprintf ppf "%a @,%s %a" 
	print_simple_expr simple_expr string print_simple_expr simple_expr2

and print_compare ppf = function 
    (Lt,_) -> fprintf ppf "<" 
  | (Le,_) -> fprintf ppf "<=" 
  | (Eq,_) -> fprintf ppf "==" 
  | (Ne,_) -> fprintf ppf "!="  (* octave *)
  | (Ge,_) -> fprintf ppf ">="  
  | (Gt,_) -> fprintf ppf ">" 

and print_colon_list ppf = function 
  | [] -> ()
  | arg :: args ->
      print_oper_expr ppf arg;
      List.iter (function arg -> fprintf ppf ": %a" print_oper_expr arg) args

and print_oper_expr_list ppf = function
  | [] -> ()
  | arg :: args ->
    print_oper_expr ppf arg;
    List.iter (function arg -> fprintf ppf "\n%a" print_oper_expr arg) args

and print_constant ppf = function 
  | Constant ( _ , string2 ) ->  fprintf ppf "%s" string2 
  | String ( xstring ) -> print_xstring ppf xstring


(* argunments of a function declaration or of an anonymous fonction handle *) 

and print_param_list ppf = function
    EmptyParamList -> fprintf ppf "()"
  | ParamList ( decl2_list ) ->
      fprintf ppf "@[<m 2>(%a)@]" print_cut_decl2_list decl2_list

and print_cut_decl2_list ppf = function
  | [] -> ()
  | arg :: args ->
    print_decl2 ppf arg;
    List.iter (function arg -> fprintf ppf ",@,%a" print_decl2 arg) args

(* assignments *) 

and print_assign_lhs ppf = function 
    LhsSimple ( simple_expr ) -> fprintf ppf "%a"  print_simple_expr simple_expr
  | LhsArgs ( exprsep_list ) ->  fprintf ppf "[%a]" print_exprsep_list exprsep_list

and print_assign_expr ppf = function 
    Assign ( string , assign_lhs , expression) -> 
      fprintf ppf "@[<h>%a %s %a@]" print_assign_lhs assign_lhs string print_expression expression

and print_declaration ppf = function 
    Global ( decl2_list ) -> 
      fprintf ppf "@[<h>global %a@]" print_decl2_list decl2_list
  | Static ( decl2_list ) -> 
      fprintf ppf "@[<h>persistent %a@]" print_decl2_list decl2_list

and print_decl2_list ppf = function
  | [] -> ()
  | arg :: args ->
    print_decl2 ppf arg;
    List.iter (function arg -> fprintf ppf ",%a" print_decl2 arg) args

and print_decl2 ppf = function 
    Declare ( identifier ) ->  print_identifier ppf identifier;
  | DeclareSet ( identifier , expression ) -> 
      fprintf ppf "%a=%a" 
	print_identifier identifier
	print_expression expression;
  | MagicTilde -> fprintf ppf  "~";
      
(* switch statement *) 

and print_case_list ppf = function 
    Nocase -> () 
  | DefaultCase ( default_case) -> print_default_case ppf default_case
  | Cases ( switch_case_list ) -> print_switch_case_list ppf  switch_case_list;
  | CasesOther ( (switch_case_list ) , default_case ) ->
      print_switch_case_list ppf  switch_case_list;
      print_default_case ppf default_case

and print_switch_case_list ppf = function
  | [] -> ()
  | arg :: args ->
    print_switch_case ppf arg;
    List.iter (function arg -> fprintf ppf "@,%a" print_switch_case arg) args

and print_switch_case ppf = function 
    Case (comments, expr , opt_list ) -> 
      if comments=[] then 
	fprintf ppf "@[<v>@[<v 2>case %a@,%a@]@]" 
	  print_opt_list expr print_opt_list opt_list 
      else
	fprintf ppf "@[<v>@[<v 2>case %a@,%a@,%a@]@]" 
	  print_opt_list comments print_opt_list expr print_opt_list opt_list 

and print_default_case ppf = function 
    Otherwize ( opt_list ) -> 
      fprintf ppf "@,@[<v 2>otherwise @,%a@]" print_opt_list opt_list 

(* sequence of statements in a for select while etc... *) 

and print_opt_list ppf = function
  | x -> print_exprs_list ppf x 

(* if with octave endif *)

and print_if_command  ppf = function 
    IfCmd ( if_cmd_list ) -> 
      fprintf ppf "@[<v>%a@,endif@]"  print_if_cmd_list if_cmd_list;
  | IfCmdWithElse ( if_cmd_list , else_clause ) ->
      fprintf ppf "@[<v>%a%a@,endif@]"
	print_if_cmd_list if_cmd_list print_else_clause else_clause;

and print_if_cmd_list ppf = function
  | [] -> ()
  | arg :: args ->
    print_if_cmd ppf arg;
    List.iter (function arg -> fprintf ppf "%a" print_if_cmd arg) args

and print_if_cmd ppf = function 
    If  (comments, expr , opt_list ) -> 
      if comments=[] then 
	fprintf ppf "@[<v 2>@[<h>if %a@]@,%a@]" 
	  print_opt_list expr print_opt_list opt_list 
      else
	fprintf ppf "@[<v 2>if %a@,%a@,%a@]"
	  print_opt_list comments print_opt_list expr print_opt_list opt_list 
  | ElseIf (comments, expr , opt_list ) -> 
      if comments=[] then 
	fprintf ppf "@,@[<v 2>@[<h>elseif %a@]@,%a@]" 
	  print_opt_list expr print_opt_list opt_list 
      else
	fprintf ppf "@,@[<v 2>elseif %a@,%a@,%a@]"
	  print_opt_list comments print_opt_list expr print_opt_list opt_list 

and print_else_clause ppf = function 
    Else ( opt_list ) -> 
      fprintf ppf "@,@[<v 2>else @,%a@]" print_opt_list opt_list

(* loop *) 

and print_loop_command  ppf = function 
    WhileCommand (comments, expr , opt_list ) -> 
      if comments=[] then 
	fprintf ppf "@[<v>@[<v 2>while %a@,%a@]@,endwhile@]" 
	  print_opt_list expr print_opt_list opt_list 
      else
	fprintf ppf "@[<v>@[<v 2>while %a@,%a@,%a@]@,endwhile@]" 
	  print_opt_list comments print_opt_list expr print_opt_list opt_list 

  |  DoUntilCommand ( opt_list , expression) ->
      fprintf ppf "@[<v>@[<v 2>do @,%a@]@,until %a@]" print_opt_list opt_list print_expression expression;
  |  ForCommand (comments, assign_expr , opt_list ) -> 
      if comments=[] then 
	fprintf ppf "@[<v>@[<v 2>for %a@,%a@]@,endfor@]" 
	  print_opt_list assign_expr print_opt_list opt_list 
      else
	fprintf ppf "@[<v>@[<v 2>for %a@,%a@,%a@]@,endfor@]" 
	  print_opt_list comments print_opt_list assign_expr print_opt_list opt_list 

(* exceptions *) 

and print_except_command ppf = function 
    UnwindCommand ( opt_list , opt_list2 ) -> 
      fprintf ppf "@[<v>@[<v 2>%s@,%a@]@,@[<v 2>%s@,%a@]@,%s@]" 
	"unwind_protect" print_opt_list opt_list 
	"unwind_protect_cleanup" print_opt_list opt_list2
	"end_unwind_protect"
  | TryCatchCommand ( opt_list , opt_list2 ) -> 
      fprintf ppf "@[<v>@[<v 2>try@,%a@]@,@[<v 2>catch@,%a@]@,end_try_catch@]" 
	print_opt_list opt_list print_opt_list opt_list2
  | TryCommand ( opt_list) ->
      fprintf ppf "@[<v>@[<v 2>try@,%a@]@,end_try_catch@]" 
	print_opt_list opt_list ;

(* function *) 

and print_mfunction ppf = function 
    FunctionNoRet ( identifier , Body ( param_list , opt_list,_) ) -> 
      fprintf ppf "@[<v 2>function %a%a@,%a@]@\nendfunction" 
	print_identifier identifier 
	print_param_list param_list  print_opt_list opt_list
  |
    FunctionNoRet ( identifier , SimpleBody ( opt_list,_) ) ->
      fprintf ppf "@[<v 2>function %a@,%a@]@\nendfunction"  
	print_identifier identifier print_opt_list opt_list

  | Function ( return_list , identifier , Body ( param_list , opt_list,_) ) ->
      fprintf ppf "@[<v 2>function %a=%a%a@,%a@]@\nendfunction"  
	print_return_list return_list 
	print_identifier identifier
	print_param_list param_list print_opt_list  opt_list

  | Function ( return_list , identifier , SimpleBody ( opt_list,_) ) ->
      fprintf ppf "@[<v 2>function %a=%a@,%a@]@\nendfunction"  
	print_return_list return_list 
	print_identifier identifier print_opt_list opt_list
      
(* list of returned values by the function *)

and print_return_list ppf = function 
    EmptyReturn  -> fprintf ppf "%s" ""
  | Return ( identifier_list ) -> 
      if (List.length identifier_list ) = 1 then 
	fprintf ppf "%a" print_identifier_list identifier_list 
      else
	fprintf ppf "[%a]" print_identifier_list identifier_list 

and print_identifier_list ppf = function
  | [] -> ()
  | arg :: args ->
    print_identifier ppf arg;
    List.iter (function arg -> fprintf ppf ", %a" print_identifier arg) args

(* checks if exprs are endend by comments *) 
	
and check_exprs_list = function 
    [] -> false 
  | [elt] -> check_exprsep_list elt 
  | _ ::elts -> check_exprs_list elts 
	
and  check_exprsep_list = function 
    [] -> false 
  | [Exprsep(x,_)] -> check_expr x 
  | _ ::elts -> check_exprsep_list elts 
	
and check_expr = function 
  | Pcomments(_) -> true
  | Dcomments(_) -> true
  | _ -> false 

(* checks that exprs is a row vector *) 

and check_matrix_isrow exprs =
    if (List.length exprs <> 1) then 
      false
    else
      check_matrix_isrow_exprsep (List.hd exprs) 

and check_matrix_isrow_exprsep  = function
  [] -> true 
  | [Exprsep(_,_)] -> true
  | Exprsep(_,sep)::elts -> 
      if check_matrix_isrow_exprsep elts = false then false 
      else if (sep = Comma) then true else false
	
(* print a row vector *) 
	
and print_rowmat ppf exprs =
fprintf ppf "@[<m 2>[%a]@]" print_rowmat1 (List.hd exprs);

and print_rowmat1 ppf  = function
    [] -> ()
  | arg :: args ->
    print_rowelt ppf arg;
    List.iter (function arg -> fprintf ppf "%a" print_rowelt arg) args
	
and print_rowelt ppf = function 
    Exprsep(x,sep) -> fprintf ppf "%a%a@," print_expr x print_sep sep;
