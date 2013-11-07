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

open Mtlb_ast;;
open Format;;

open Mdl_configuration;;

(* pretty printer of an ast to a target language *)

let nsp_dict_fun = function
  | "inf" -> "%inf"
  | "NaN" -> "%nan"
  | "pi" -> "%pi"
  | "end" -> "$"
  | s -> s
;;

let nsp_dict1_fun = function
  | "print" -> "disp"
  | s -> nsp_dict_fun s
;;

let no_dict s = s;;



let rec get_translate_to_target lang =
  match lang with
  | Mdl_configuration.Target_mtlb lang ->
    (match lang with
(*
    | Mdl_configuration.Mtlb_target -> id
*)
    | Mdl_configuration.Octave
    | Mdl_configuration.Matlab
    | Mdl_configuration.Scicos_host Mdl_configuration.Hypermath -> no_dict
    | Mdl_configuration.Scicos_host Mdl_configuration.ScicosLab -> nsp_dict1_fun
    | Mdl_configuration.Scicos_host Mdl_configuration.Nsp -> nsp_dict_fun)
  | Mdl_configuration.Target_simulink lang ->
    get_translate_to_target (Target_mtlb (Scicos_host lang))

  | Mdl_configuration.Target_sime _ ->
    assert false
;;

let translate_to_target id = get_translate_to_target
 (Configuration.get_target_language ()) id
;;

let close_block_dict_fun = function
  | "endfor" -> "end"
  | "endif" -> "end"
  | "endwhile" -> "end"
  | "endswitch" -> "end"
  | "end_try_catch" -> "end"
  | s -> s

let rec get_translate_close_block_to_target lang =
  match lang with
  | Mdl_configuration.Target_mtlb lang ->
    (match lang with
(*
    | Mdl_configuration.Mtlb_target -> close_block_dict_fun
*)
    | Mdl_configuration.Octave -> no_dict
    | Mdl_configuration.Matlab -> close_block_dict_fun
    | Scicos_host ScicosLab
    | Scicos_host Nsp -> close_block_dict_fun
    | Scicos_host Hypermath -> no_dict)
  | Mdl_configuration.Target_simulink lang ->
    get_translate_close_block_to_target (Target_mtlb (Scicos_host lang))
  | Mdl_configuration.Target_sime _ ->
    assert false
;;

let translate_close_block_to_target id =
  get_translate_close_block_to_target (Configuration.get_target_language ())
  id
;;

let close_fun_dict_fun = function
  | "endfunction" -> "end"
  | s -> s

let rec get_translate_close_fun_to_target lang =
  match lang with
  | Mdl_configuration.Target_mtlb lang ->
    (match lang with
(*
    | Mdl_configuration.Mtlb_target -> close_fun_dict_fun
*)
    | Mdl_configuration.Octave -> no_dict
    | Mdl_configuration.Matlab -> close_fun_dict_fun
    | Scicos_host ScicosLab
    | Scicos_host Nsp -> no_dict
    | Scicos_host Hypermath -> close_fun_dict_fun)
  | Mdl_configuration.Target_simulink lang ->
    get_translate_close_fun_to_target (Target_mtlb (Scicos_host lang))
  | Mdl_configuration.Target_sime _ ->
    assert false
;;

let translate_close_fun_to_target id =
  get_translate_close_fun_to_target (Configuration.get_target_language ()) id
;;

let comment_char_nsp_dict_fun = function
  | '#' -> " //"
  | '%' -> " //"
  | _s ->  assert false

let comment_char_matlab_dict_fun = function
  | '#'
  | '%' -> " %"
  | _s -> assert false

let comment_char_octave_dict_fun = function
  | '#' -> " #"
  | '%' -> " %"
  | _s -> assert false

let rec get_translate_comment_char_to_target lang =
  match lang with
  | Mdl_configuration.Target_mtlb lang ->
    (match lang with
(*
    | Mdl_configuration.Mtlb_target -> comment_char_matlab_dict_fun
*)
    | Mdl_configuration.Octave -> comment_char_octave_dict_fun
    | Mdl_configuration.Matlab -> comment_char_matlab_dict_fun
    | Scicos_host ScicosLab
    | Scicos_host Nsp -> comment_char_nsp_dict_fun
    | Scicos_host Hypermath -> comment_char_nsp_dict_fun)
  | Mdl_configuration.Target_simulink lang ->
    get_translate_comment_char_to_target (Target_mtlb (Scicos_host lang))
  | Mdl_configuration.Target_sime _ ->
    assert false
;;

let translate_comment_char_to_target id =
  get_translate_comment_char_to_target (Configuration.get_target_language ())
  id
;;

let rec get_translate_not_op_to_target lang =
  match lang with
  | Mdl_configuration.Target_mtlb lang ->
    (match lang with
(*
    | Mdl_configuration.Mtlb_target -> "!"
*)
    | Mdl_configuration.Octave -> "!"
    | Mdl_configuration.Matlab -> "!"
    | Scicos_host ScicosLab
    | Scicos_host Nsp -> "~"
    | Scicos_host Hypermath -> "!")
  | Mdl_configuration.Target_simulink lang ->
    get_translate_not_op_to_target (Target_mtlb (Scicos_host lang))
  | Mdl_configuration.Target_sime _ ->
    assert false
;;

let translate_not_op_to_target () =
  get_translate_not_op_to_target (Configuration.get_target_language ())
;;

(* print_exprs_list is enclosed in vertical box *)

let rec print_exprs_list ppf = function
  | [] -> ()
  | elt :: elts ->
      let desc = elt.Ast_node.ast_desc in
      fprintf ppf "@[<hov>%a@]" print_exprsep_list desc;
      List.iter
        (function arg ->
          let desc = arg.Ast_node.ast_desc in
          fprintf ppf "@,@[<hov>%a@]"
            print_exprsep_list desc) elts

(* a list of expression on the same line *)

and  print_exprsep_list ppf arg =
  print_exprsep_list_1 ppf None arg

and print_exprsep_list_1 ppf previous_sep = function
  | [] -> ()
  | elt:: elts ->
      let last1 = print_exprsep_1 ppf previous_sep elt in
      print_exprsep_list_1 ppf (Some last1) elts

and print_exprsep_1 ppf previous_sep elt =
  match elt.Ast_node.ast_desc  with
    Exprsep(x,sep) ->
      let sep_desc = sep.Ast_node.ast_desc in
      if previous_sep <> None then
        fprintf ppf "@,%a%a" print_expr x print_sep sep_desc
      else
        fprintf ppf "%a%a" print_expr x print_sep sep_desc;
      sep_desc

and print_sep ppf = function
  | Comma -> fprintf ppf "%s" ",";
  | Newline -> fprintf ppf "%s" "";
  | Semi -> fprintf ppf ";";
  | Sep_None -> fprintf ppf "%s" "";

(* list of Expr or Sep *)

(*
and print_expr_or_sep_list ppf = function
  | [] -> ()
  | { Ast_node.ast_desc=Sep(x);_} :: _ ->
      fprintf ppf "[%a]" print_sep x.Ast_node.ast_desc
  | { Ast_node.ast_desc=Expr(x);_} :: _ ->
      fprintf ppf "[%a]" print_expr x
*)

(* expressions *)

and print_expr ppf expr =
  match expr.Ast_node.ast_desc with
  | Expression(exp) -> fprintf ppf "%a" print_expression exp;
  | Command(cmd) -> fprintf ppf "%a" print_command cmd;
  | WordListCmd(identifier,word_list) ->
      fprintf ppf "%a(%a)" print_identifier identifier
        print_word_list word_list
  | Comments(string) -> fprintf ppf "%s" string
  | Pcomments(string) -> fprintf ppf "%s%s"
        (translate_comment_char_to_target '%')
        string
  | Dcomments(string) -> fprintf ppf "%s%s"
        (translate_comment_char_to_target '#')
        string


and print_word_list ppf word_list =
  match word_list.Ast_node.ast_desc with
  | [] -> ()
  | arg :: args ->
      print_word ppf arg;
      List.iter (function arg -> fprintf ppf ", %a" print_word arg) args

and print_word ppf word =
  match word with
  | SQ(x) ->   fprintf ppf "'%s'" x (* print_xstring ppf x *)
  | DQ(x) ->   fprintf ppf "\"%s\"" x (* print_xstring ppf x *)

(* xxx  *)

and print_dq_string ppf y =
  fprintf ppf "\"";
  String.iter (function arg -> print_dq_char ppf arg) y;
  fprintf ppf "\"";

and print_sq_string ppf y =
  fprintf ppf "\'";
  String.iter (function arg -> print_sq_char ppf arg) y;
  fprintf ppf "\'";

and print_dq_char ppf = function
  | '\n' -> fprintf ppf "%s" "\\n"
  |  x   -> fprintf ppf "%c" x

and print_sq_char ppf = function
  | '\n' -> fprintf ppf "%s" "\\n"
  |  x   -> fprintf ppf "%c" x

and print_expression ppf expression =
  match expression.Ast_node.ast_desc with
  | SimpleExpr(simple_expr) ->
      fprintf ppf "@[<h>%a@]" print_simple_expr simple_expr
  | AssignExpr ( assign_expr) ->  print_assign_expr ppf assign_expr;
  | AnonFcnHandle ( param_list, statement ) ->
      fprintf ppf "@@%a %a"
        print_param_list param_list print_expression statement;

and print_command ppf command =
  match command.Ast_node.ast_desc with
  | Declaration ( declaration ) ->
      fprintf ppf "%a" print_declaration declaration
  | Switch ( expression,  case_list ) ->
      fprintf ppf "@[<v>@[<v 2>switch %a@,%a@]@,%s@]"
        print_expression expression print_case_list case_list
        (translate_close_block_to_target "endswitch")
  | IfCommand ( if_command) -> print_if_command ppf if_command
  | LoopCommand ( loop_command ) -> print_loop_command ppf loop_command;
  | JumpCommand ( jump_command ) -> print_jump_command ppf jump_command;
  | ExceptCommand ( except_command) ->
      fprintf ppf "%a" print_except_command except_command;
  | SciptFile ( _ ) -> ()
  | MFunction ( mfunction ) -> print_mfunction ppf mfunction;

and print_jump_command ppf jump_command=
  match jump_command.Ast_node.ast_desc with
  | Break -> fprintf ppf "%s" "break"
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
  | PexpMetaIdentifier (meta_identifier) ->
      fprintf ppf "%s" meta_identifier.Ast_node.ast_desc
  | PexpSuperIdentifier ( superclass_identifier) ->
      fprintf ppf "%s"  superclass_identifier.Ast_node.ast_desc
  | PexpExpression ( expression ) ->
      (* we can print expression inside parentheses
       * with continuation on matlab or just newline on octave
       *)
      fprintf ppf "(%a)"  print_expression expression;

and print_identifier ppf x = fprintf ppf "%s" (translate_to_target x.Ast_node.ast_desc)

and print_arg_list ppf arg_list =
  match arg_list.Ast_node.ast_desc with
  | [] -> ()
  | arg :: args ->
    print_arg ppf arg;
    List.iter (function arg -> fprintf ppf ", %a" print_arg arg) args

and print_arg ppf arg =
  match arg.Ast_node.ast_desc with
  | ArgExpression ( expression ) -> print_expression ppf expression;
  | ArgColon -> fprintf ppf  ":"
  | ArgTilde ->  fprintf ppf  "~"

and print_oper_expr ppf oper_expr =
  match oper_expr.Ast_node.ast_desc with
    PrimaryExpr ( primary_expr) ->
      print_primary_expr ppf primary_expr.Ast_node.ast_desc;
  | PostfixOp ( string,  oper_expr ) ->
      fprintf ppf "%a%s" print_oper_expr
        oper_expr string
  | IndexExpr ( oper_expr,  arg_list,  string1, string2 ) ->
      (* using a matlab box *)
      fprintf ppf "%a@[@{<m>%s%a%s@}@]"
        print_oper_expr oper_expr
        string1 print_arg_list arg_list string2
  | IndirectRef ( oper_expr,  expression ) ->
      fprintf ppf ("%a.(%a)")
        print_oper_expr oper_expr print_expression expression;
  | IndirectRefU ( oper_expr,identifier ) ->
      fprintf ppf ("%a.%a") print_oper_expr oper_expr print_identifier identifier;
  | PrefixOpUnary ( string,  oper_expr ) ->
      (match string with
      | "!" -> fprintf ppf "%s%a" (translate_not_op_to_target ())
            print_oper_expr oper_expr
      | _   -> fprintf ppf "%s%a" string print_oper_expr oper_expr)
  | BinaryOp ( string,  oper_expr,  oper_expr1) ->
      fprintf ppf ("%a %s@, %a") print_oper_expr oper_expr string
        print_oper_expr oper_expr1;
  | Op_stars (stars,  oper_expr,  oper_expr1) ->
      fprintf ppf ("%a %a@, %a") print_oper_expr oper_expr
        print_stars stars
        print_oper_expr oper_expr1;
  | Op_divs  (divs,  oper_expr,  oper_expr1) ->
      fprintf ppf ("%a %a@, %a") print_oper_expr oper_expr
        print_divs divs
        print_oper_expr oper_expr1;

and print_stars ppf stars =
  match stars.Ast_node.ast_desc with
  | (Star, _ ) ->
      fprintf ppf "*";
  | (Dot_star, _ ) ->
      fprintf ppf " .*"

and print_divs  ppf divs =
  match divs.Ast_node.ast_desc with
  | (Slash, _ ) -> fprintf ppf "/"
  | (Bslash, _ ) -> fprintf ppf "\\"
  | (Dot_slash, _ ) -> fprintf ppf " ./"
  | (Dot_bslash, _ ) -> fprintf ppf " .\\"

and print_simple_expr ppf simple_expr =
  match simple_expr.Ast_node.ast_desc with
  | ColonExpr ( oper_expr_list ) -> print_colon_list ppf oper_expr_list;
  | SexpBinaryOp ( string,  simple_expr,   simple_expr2 ) ->
      fprintf ppf "%a %s@, %a"
        print_simple_expr simple_expr string print_simple_expr simple_expr2
  | Op_compare ( compare,  simple_expr,   simple_expr2 )  ->
      fprintf ppf "%a @,%a %a"
        print_simple_expr simple_expr print_compare compare print_simple_expr simple_expr2
  | BooleanOp ( string,  simple_expr,   simple_expr2) ->
      fprintf ppf "%a @,%s %a"
        print_simple_expr simple_expr string print_simple_expr simple_expr2

and print_compare ppf compare =
  match compare.Ast_node.ast_desc with
  | (Lt,_) -> fprintf ppf "<"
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

(*
and print_oper_expr_list ppf = function
  | [] -> ()
  | arg :: args ->
    print_oper_expr ppf arg;
    List.iter (function arg -> fprintf ppf "\n%a" print_oper_expr arg) args
*)

and print_constant ppf constant =
  match constant.Ast_node.ast_desc with
  | Constant c ->
    match c with
    | Num s
    | Imag_num s -> fprintf ppf "%s" s
    | Dq_string s -> print_dq_string ppf s
    | Sq_string s -> print_sq_string ppf s

(* argunments of a function declaration or of an anonymous fonction handle *)

and print_param_list ppf param_list =
  match param_list.Ast_node.ast_desc with
  | EmptyParamList -> fprintf ppf "()"
  | ParamList ( decl2_list ) ->
      fprintf ppf "@[@{<m>(%a)@}@]" print_cut_decl2_list decl2_list

and print_cut_decl2_list ppf = function
  | [] -> ()
  | arg :: args ->
    print_decl2 ppf arg;
    List.iter (function arg -> fprintf ppf ",@,%a" print_decl2 arg) args

(* assignments *)

and print_assign_lhs ppf assign_lhs =
  match  assign_lhs.Ast_node.ast_desc with
  | LhsSimple ( simple_expr ) ->
      fprintf ppf "%a"  print_simple_expr simple_expr
  | LhsArgs ( exprsep_list ) ->
      fprintf ppf "[%a]" print_exprsep_list exprsep_list.Ast_node.ast_desc

and print_assign_expr ppf assign_expr =
    match assign_expr.Ast_node.ast_desc with
    | Assign ( string,  assign_lhs,  expression) ->
        fprintf ppf "@[<h>%a %s %a@]" print_assign_lhs assign_lhs
          string print_expression expression

and print_declaration ppf declaration =
  match declaration.Ast_node.ast_desc with
  | Global ( decl2_list ) ->
      fprintf ppf "@[<h>global %a@]" print_decl2_list decl2_list
  | Static ( decl2_list ) ->
      fprintf ppf "@[<h>persistent %a@]" print_decl2_list decl2_list

and print_decl2_list ppf = function
  | [] -> ()
  | arg :: args ->
    print_decl2 ppf arg;
    List.iter (function arg -> fprintf ppf ",%a" print_decl2 arg) args

and print_decl2 ppf decl2 =
  match  decl2.Ast_node.ast_desc with
  | Declare ( identifier ) ->  print_identifier ppf identifier;
  | DeclareSet ( identifier,  expression ) ->
      fprintf ppf "%a=%a"
        print_identifier identifier
        print_expression expression;
  | MagicTilde -> fprintf ppf  "~";

(* switch statement *)

and print_case_list ppf case_list =
  match  case_list.Ast_node.ast_desc with
  | Nocase -> ()
  | DefaultCase ( default_case) -> print_default_case ppf default_case
  | Cases ( switch_case_list ) -> print_switch_case_list ppf  switch_case_list;
  | CasesOther ( (switch_case_list ),  default_case ) ->
      print_switch_case_list ppf  switch_case_list;
      print_default_case ppf default_case

and print_switch_case_list ppf = function
  | [] -> ()
  | arg :: args ->
    print_switch_case ppf arg;
    List.iter (function arg -> fprintf ppf "@,%a" print_switch_case arg) args

and print_switch_case ppf switch_case =
  match switch_case.Ast_node.ast_desc with
  | Case (comments, expr,  opt_list ) ->
      let comments_desc = comments.Ast_node.ast_desc in
      if comments_desc = [] then
        fprintf ppf "@[<v>@[<v 2>case %a@,%a@]@]"
          print_opt_list expr print_opt_list opt_list
      else
        fprintf ppf "@[<v>@[<v 2>case %a@,%a@,%a@]@]"
          print_opt_list comments print_opt_list expr print_opt_list opt_list

and print_default_case ppf  default_case =
  match default_case.Ast_node.ast_desc with
  | Otherwize ( opt_list ) ->
      fprintf ppf "@,@[<v 2>otherwise @,%a@]" print_opt_list opt_list

(* sequence of statements in a for select while etc... *)

and print_opt_list ppf = function
  | x -> print_exprs_list ppf x.Ast_node.ast_desc

(* if with octave endif *)

and print_if_command  ppf if_command =
  match if_command.Ast_node.ast_desc with
  | IfCmd ( if_cmd_list ) ->
      fprintf ppf "@[<v>%a@,%s@]"  print_if_cmd_list if_cmd_list
          (translate_close_block_to_target "endif")
  | IfCmdWithElse ( if_cmd_list,  else_clause ) ->
      fprintf ppf "@[<v>%a%a@,%s@]"
        print_if_cmd_list if_cmd_list print_else_clause else_clause
            (translate_close_block_to_target "endif")

and print_if_cmd_list ppf = function
  | [] -> ()
  | arg :: args ->
    print_if_cmd ppf arg;
    List.iter (function arg -> fprintf ppf "%a" print_if_cmd arg) args

and print_if_cmd ppf if_cmd =
  match if_cmd.Ast_node.ast_desc with
  | If  (comments, expr,  opt_list ) ->
      let comments_desc = comments.Ast_node.ast_desc in
      if comments_desc = [] then
        fprintf ppf "@[<v 2>@[<h>if %a@]@,%a@]"
          print_opt_list expr print_opt_list opt_list
      else
        fprintf ppf "@[<v 2>if %a@,%a@,%a@]"
          print_opt_list comments print_opt_list expr print_opt_list opt_list
  | ElseIf (comments, expr,  opt_list ) ->
      let comments_desc = comments.Ast_node.ast_desc in
      if comments_desc = [] then
        fprintf ppf "@,@[<v 2>@[<h>elseif %a@]@,%a@]"
          print_opt_list expr print_opt_list opt_list
      else
        fprintf ppf "@,@[<v 2>elseif %a@,%a@,%a@]"
          print_opt_list comments print_opt_list expr print_opt_list opt_list

and print_else_clause ppf else_clause =
 match else_clause.Ast_node.ast_desc with
 | Else ( opt_list ) ->
     fprintf ppf "@,@[<v 2>else @,%a@]" print_opt_list opt_list

(* loop *)

and print_loop_command  ppf loop_command =
  match loop_command.Ast_node.ast_desc with
  | WhileCommand (comments, expr,  opt_list ) ->
      let comments_desc = comments.Ast_node.ast_desc in
      if comments_desc = [] then
        fprintf ppf "@[<v>@[<v 2>while %a@,%a@]@,%s@]"
          print_opt_list expr print_opt_list opt_list
          (translate_close_block_to_target "endwhile")
      else
        fprintf ppf "@[<v>@[<v 2>while %a@,%a@,%a@]@,%s@]"
          print_opt_list comments print_opt_list expr print_opt_list opt_list
          (translate_close_block_to_target "endwhile")

  | DoUntilCommand ( opt_list,  expression) ->
      fprintf ppf "@[<v>@[<v 2>do @,%a@]@,until %a@]"
        print_opt_list opt_list print_expression expression;
  |  ForCommand (comments, assign_expr,  opt_list ) ->
      let comments_desc = comments.Ast_node.ast_desc in
      if comments_desc = [] then
        fprintf ppf "@[<v>@[<v 2>for %a@,%a@]@,%s@]"
          print_opt_list assign_expr print_opt_list opt_list
          (translate_close_block_to_target "endfor")
      else
        fprintf ppf "@[<v>@[<v 2>for %a@,%a@,%a@]@,%s@]"
          print_opt_list comments print_opt_list assign_expr print_opt_list opt_list
          (translate_close_block_to_target "endfor")

(* exceptions *)

and print_except_command ppf except_command =
  match except_command.Ast_node.ast_desc with
  | UnwindCommand ( opt_list,  opt_list2 ) ->
      fprintf ppf "@[<v>@[<v 2>%s@,%a@]@,@[<v 2>%s@,%a@]@,%s@]"
        "unwind_protect" print_opt_list opt_list
        "unwind_protect_cleanup" print_opt_list opt_list2
        "end_unwind_protect"
  | TryCatchCommand ( opt_list,  opt_list2 ) ->
      fprintf ppf "@[<v>@[<v 2>try@,%a@]@,@[<v 2>catch@,%a@]@,%s@]"
        print_opt_list opt_list print_opt_list opt_list2
        (translate_close_block_to_target "end_try_catch")
  | TryCommand ( opt_list) ->
      fprintf ppf "@[<v>@[<v 2>try@,%a@]@,%s@]"
        print_opt_list opt_list
        (translate_close_block_to_target "end_try_catch")

(* function *)

and print_mfunction ppf mfunction =
  match mfunction.Ast_node.ast_desc with
  | FunctionNoRet ( identifier, {Ast_node.ast_desc= Body ( param_list,  opt_list,_);_} ) ->
      fprintf ppf "@[<v>@[<v 2>function %a%a@,%a@]@,%s@]"
        print_identifier identifier
        print_param_list param_list  print_opt_list opt_list
        (translate_close_fun_to_target "endfunction")
  | FunctionNoRet ( identifier, {Ast_node.ast_desc= SimpleBody ( opt_list,_);_} ) ->
      fprintf ppf "@[<v>@[<v 2>function %a@,%a@]@,%s@]"
        print_identifier identifier print_opt_list opt_list
        (translate_close_fun_to_target "endfunction")
  | Function ( return_list, identifier,
               {Ast_node.ast_desc = Body ( param_list,  opt_list,_); _} ) ->
      fprintf ppf "@[<v>@[<v 2>function %a=%a%a@,%a@]@,%s@]"
        print_return_list return_list
        print_identifier identifier
        print_param_list param_list print_opt_list  opt_list
        (translate_close_fun_to_target "endfunction")
  | Function ( return_list,  identifier, {Ast_node.ast_desc=  SimpleBody ( opt_list,_);_} ) ->
      fprintf ppf "@[<v>@[<v 2>function %a=%a@,%a@]@,%s@]"
        print_return_list return_list
        print_identifier identifier print_opt_list opt_list
        (translate_close_fun_to_target "endfunction")

(* list of returned values by the function *)

and print_return_list ppf return_list =
  match return_list.Ast_node.ast_desc with
  | EmptyReturn -> fprintf ppf "%s" ""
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
  | [] -> false
  | [elt] -> check_exprsep_list elt.Ast_node.ast_desc
  | _ :: elts -> check_exprs_list elts

and check_exprsep_list = function
  | [] -> false
  | [ {Ast_node.ast_desc = Exprsep (x, _); _} ] -> check_expr x
  | _ :: elts -> check_exprsep_list elts

and check_expr expr =
  match expr.Ast_node.ast_desc with
  | Pcomments _
  | Dcomments _ -> true
  | _ -> false

(* checks that exprs is a row vector *)

and check_matrix_isrow exprs =
  List.length exprs == 1 &&
  check_matrix_isrow_exprsep_list (List.hd exprs).Ast_node.ast_desc

(*
and check_matrix_isrow exprs =
  if (List.length exprs <> 1) then
    false
  else
    check_matrix_isrow_exprsep_list  (List.hd exprs).Ast_node.ast_desc
*)

and check_matrix_isrow_exprsep_list = function
  | [] -> true
  | [x] ->
      ( match x.Ast_node.ast_desc with
      | Exprsep(_,_) -> true )
  | x :: elts ->
    check_matrix_isrow_exprsep_list elts &&
    match x.Ast_node.ast_desc with
    | Exprsep(_,sep) -> sep.Ast_node.ast_desc = Comma

(* print a row vector *)

and print_rowmat ppf exprs =
  fprintf ppf "@[@{<m>[%a]@}@]" print_rowmat1 (List.hd exprs).Ast_node.ast_desc;

and print_rowmat1 ppf  = function
  | [] -> ()
  | arg :: args ->
    print_rowelt ppf arg;
    List.iter (function arg -> fprintf ppf "%a" print_rowelt arg) args

and print_rowelt ppf rowelt =
  match rowelt.Ast_node.ast_desc with
  | Exprsep(x,sep) ->
      fprintf ppf "%a%a@," print_expr x print_sep sep.Ast_node.ast_desc;
;;

(* Misc *)

let rec pp_nsp ppf ast =
  print_ast_desc ppf ast.Ast_node.ast_desc

and print_ast_desc ppf = function
    Ast(exprs) -> fprintf ppf "@[<v>%a@]" print_exprs_list exprs;
;;

let pp_mtlb_ast = pp_nsp;;

(*
 Local Variables:
  compile-command: "cd ../..; make"
  End:
*)
