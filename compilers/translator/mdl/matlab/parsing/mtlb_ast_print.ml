(* Beginning of ocamlprintc-3.3+dev4 generated code *)

open Ast_node_print;;

let print_parsing ppf = function
  | Mtlb_ast.ParsingMtlb -> Format.fprintf ppf "%s" "ParsingMtlb"
;;

let rec print_implementation_file pp_info ppf = function
  | i_i_i_a ->
    print_ast_node (print_implementation_file_desc pp_info) pp_info ppf
     i_i_i_a

and print_implementation_file_desc pp_info ppf = function
  | Mtlb_ast.Ast i_e_l ->
    Format.fprintf ppf "@[<1>%s@ " "Ast";
    Lib_print.print_List (print_exprs pp_info) ppf i_e_l;
    Format.fprintf ppf "%,@]"

and print_exprs pp_info ppf = function
  | i_e_i_a -> print_ast_node (print_exprs_desc pp_info) pp_info ppf i_e_i_a

and print_exprs_desc pp_info ppf = function
  | i_e_l -> Lib_print.print_List (print_exprsep pp_info) ppf i_e_l

and print_exprsep pp_info ppf = function
  | i_e_i_a ->
    print_ast_node (print_exprsep_desc pp_info) pp_info ppf i_e_i_a

and print_exprsep_desc pp_info ppf = function
  | Mtlb_ast.Exprsep (i_e, i_s) ->
    Format.fprintf ppf "@[<1>%s@ " "Exprsep";
    Format.fprintf ppf "%,@[<1>(@,"; print_expr pp_info ppf i_e;
    Format.fprintf ppf "%,,@ "; print_sep pp_info ppf i_s;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"

and print_expr_or_sep pp_info ppf = function
  | i_e_i_a ->
    print_ast_node (print_expr_or_sep_desc pp_info) pp_info ppf i_e_i_a

and print_expr_or_sep_desc pp_info ppf = function
  | Mtlb_ast.Expr i_e ->
    Format.fprintf ppf "@[<1>%s@ " "Expr"; print_expr pp_info ppf i_e;
    Format.fprintf ppf "%,@]"
  | Mtlb_ast.Sep i_s ->
    Format.fprintf ppf "@[<1>%s@ " "Sep"; print_sep pp_info ppf i_s;
    Format.fprintf ppf "%,@]"

and print_sep pp_info ppf = function
  | i_s_i_a -> print_ast_node (print_sep_desc pp_info) pp_info ppf i_s_i_a

and print_sep_desc _pp_info ppf = function
  | Mtlb_ast.Comma -> Format.fprintf ppf "%s" "Comma"
  | Mtlb_ast.Newline -> Format.fprintf ppf "%s" "Newline"
  | Mtlb_ast.Semi -> Format.fprintf ppf "%s" "Semi"
  | Mtlb_ast.Sep_None -> Format.fprintf ppf "%s" "Sep_None"

and print_expr pp_info ppf = function
  | i_e_i_a -> print_ast_node (print_expr_desc pp_info) pp_info ppf i_e_i_a

and print_expr_desc pp_info ppf = function
  | Mtlb_ast.Expression i_e ->
    Format.fprintf ppf "@[<1>%s@ " "Expression";
    print_expression pp_info ppf i_e; Format.fprintf ppf "%,@]"
  | Mtlb_ast.Command i_c ->
    Format.fprintf ppf "@[<1>%s@ " "Command"; print_command pp_info ppf i_c;
    Format.fprintf ppf "%,@]"
  | Mtlb_ast.WordListCmd (i_i, i_w) ->
    Format.fprintf ppf "@[<1>%s@ " "WordListCmd";
    Format.fprintf ppf "%,@[<1>(@,"; print_identifier pp_info ppf i_i;
    Format.fprintf ppf "%,,@ "; print_word_list pp_info ppf i_w;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"
  | Mtlb_ast.Comments s ->
    Format.fprintf ppf "@[<1>%s@ " "Comments";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Mtlb_ast.Pcomments s ->
    Format.fprintf ppf "@[<1>%s@ " "Pcomments";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Mtlb_ast.Dcomments s ->
    Format.fprintf ppf "@[<1>%s@ " "Dcomments";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"

and print_word_list pp_info ppf = function
  | i_w_i_a ->
    print_ast_node (print_word_list_desc pp_info) pp_info ppf i_w_i_a

and print_word_list_desc pp_info ppf = function
  | i_w_l -> Lib_print.print_List (print_wcmds_desc pp_info) ppf i_w_l

and print_wcmds_desc _pp_info ppf = function
  | Mtlb_ast.SQ s ->
    Format.fprintf ppf "@[<1>%s@ " "SQ"; Lib_print.print_quoted_string ppf s;
    Format.fprintf ppf "%,@]"
  | Mtlb_ast.DQ s ->
    Format.fprintf ppf "@[<1>%s@ " "DQ"; Lib_print.print_quoted_string ppf s;
    Format.fprintf ppf "%,@]"

and print_xstring pp_info ppf = function
  | i_x_i_a ->
    print_ast_node (print_xstring_desc pp_info) pp_info ppf i_x_i_a

and print_xstring_desc _pp_info ppf = function
  | Mtlb_ast.ConstantString (s, s0) ->
    Format.fprintf ppf "@[<1>%s@ " "ConstantString";
    Format.fprintf ppf "%,@[<1>(@,"; Lib_print.print_quoted_string ppf s;
    Format.fprintf ppf "%,,@ "; Lib_print.print_quoted_string ppf s0;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"

and print_expression pp_info ppf = function
  | i_e_i_a ->
    print_ast_node (print_expression_desc pp_info) pp_info ppf i_e_i_a

and print_expression_desc pp_info ppf = function
  | Mtlb_ast.SimpleExpr i_s ->
    Format.fprintf ppf "@[<1>%s@ " "SimpleExpr";
    print_simple_expr pp_info ppf i_s; Format.fprintf ppf "%,@]"
  | Mtlb_ast.AssignExpr i_a ->
    Format.fprintf ppf "@[<1>%s@ " "AssignExpr";
    print_assign_expr pp_info ppf i_a; Format.fprintf ppf "%,@]"
  | Mtlb_ast.AnonFcnHandle (i_p, i_e) ->
    Format.fprintf ppf "@[<1>%s@ " "AnonFcnHandle";
    Format.fprintf ppf "%,@[<1>(@,"; print_param_list pp_info ppf i_p;
    Format.fprintf ppf "%,,@ "; print_expression pp_info ppf i_e;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"

and print_command pp_info ppf = function
  | i_c_i_a ->
    print_ast_node (print_command_desc pp_info) pp_info ppf i_c_i_a

and print_command_desc pp_info ppf = function
  | Mtlb_ast.Declaration i_d ->
    Format.fprintf ppf "@[<1>%s@ " "Declaration";
    print_declaration pp_info ppf i_d; Format.fprintf ppf "%,@]"
  | Mtlb_ast.Switch (i_e, i_c) ->
    Format.fprintf ppf "@[<1>%s@ " "Switch"; Format.fprintf ppf "%,@[<1>(@,";
    print_expression pp_info ppf i_e; Format.fprintf ppf "%,,@ ";
    print_case_list pp_info ppf i_c; Format.fprintf ppf "%,@,)@]";
    Format.fprintf ppf "%,@]"
  | Mtlb_ast.IfCommand i_i ->
    Format.fprintf ppf "@[<1>%s@ " "IfCommand";
    print_if_command pp_info ppf i_i; Format.fprintf ppf "%,@]"
  | Mtlb_ast.LoopCommand i_l ->
    Format.fprintf ppf "@[<1>%s@ " "LoopCommand";
    print_loop_command pp_info ppf i_l; Format.fprintf ppf "%,@]"
  | Mtlb_ast.JumpCommand i_j ->
    Format.fprintf ppf "@[<1>%s@ " "JumpCommand";
    print_jump_command pp_info ppf i_j; Format.fprintf ppf "%,@]"
  | Mtlb_ast.ExceptCommand i_e ->
    Format.fprintf ppf "@[<1>%s@ " "ExceptCommand";
    print_except_command pp_info ppf i_e; Format.fprintf ppf "%,@]"
  | Mtlb_ast.SciptFile i_o ->
    Format.fprintf ppf "@[<1>%s@ " "SciptFile";
    print_opt_list pp_info ppf i_o; Format.fprintf ppf "%,@]"
  | Mtlb_ast.MFunction i_m ->
    Format.fprintf ppf "@[<1>%s@ " "MFunction";
    print_mfunction pp_info ppf i_m; Format.fprintf ppf "%,@]"

and print_jump_command pp_info ppf = function
  | i_j_i_a ->
    print_ast_node (print_jump_command_desc pp_info) pp_info ppf i_j_i_a

and print_jump_command_desc _pp_info ppf = function
  | Mtlb_ast.Break -> Format.fprintf ppf "%s" "Break"
  | Mtlb_ast.FReturn -> Format.fprintf ppf "%s" "FReturn"
  | Mtlb_ast.Continue -> Format.fprintf ppf "%s" "Continue"

and print_primary_expr pp_info ppf = function
  | i_p_i_a ->
    print_ast_node (print_primary_expr_desc pp_info) pp_info ppf i_p_i_a

and print_primary_expr_desc pp_info ppf = function
  | Mtlb_ast.PexpIdentifier i_i ->
    Format.fprintf ppf "@[<1>%s@ " "PexpIdentifier";
    print_identifier pp_info ppf i_i; Format.fprintf ppf "%,@]"
  | Mtlb_ast.PexpConstant i_c ->
    Format.fprintf ppf "@[<1>%s@ " "PexpConstant";
    print_constant pp_info ppf i_c; Format.fprintf ppf "%,@]"
  | Mtlb_ast.PexpFcnHandle i_i ->
    Format.fprintf ppf "@[<1>%s@ " "PexpFcnHandle";
    print_identifier pp_info ppf i_i; Format.fprintf ppf "%,@]"
  | Mtlb_ast.PexpMatrix i_e_l ->
    Format.fprintf ppf "@[<1>%s@ " "PexpMatrix";
    Lib_print.print_List (print_exprs pp_info) ppf i_e_l;
    Format.fprintf ppf "%,@]"
  | Mtlb_ast.PexpCell i_e_l ->
    Format.fprintf ppf "@[<1>%s@ " "PexpCell";
    Lib_print.print_List (print_exprs pp_info) ppf i_e_l;
    Format.fprintf ppf "%,@]"
  | Mtlb_ast.PexpMetaIdentifier i_m ->
    Format.fprintf ppf "@[<1>%s@ " "PexpMetaIdentifier";
    print_meta_identifier pp_info ppf i_m; Format.fprintf ppf "%,@]"
  | Mtlb_ast.PexpSuperIdentifier i_s ->
    Format.fprintf ppf "@[<1>%s@ " "PexpSuperIdentifier";
    print_superclass_identifier pp_info ppf i_s; Format.fprintf ppf "%,@]"
  | Mtlb_ast.PexpExpression i_e ->
    Format.fprintf ppf "@[<1>%s@ " "PexpExpression";
    print_expression pp_info ppf i_e; Format.fprintf ppf "%,@]"

and print_identifier pp_info ppf = function
  | i_i_i_a ->
    print_ast_node (print_identifier_desc pp_info) pp_info ppf i_i_i_a

and print_identifier_desc _pp_info ppf = function
  | s -> Lib_print.print_quoted_string ppf s

and print_meta_identifier pp_info ppf = function
  | i_m_i_a ->
    print_ast_node (print_meta_identifier_desc pp_info) pp_info ppf i_m_i_a

and print_meta_identifier_desc _pp_info ppf = function
  | s -> Lib_print.print_quoted_string ppf s

and print_superclass_identifier pp_info ppf = function
  | i_s_i_a ->
    print_ast_node (print_superclass_identifier_desc pp_info) pp_info ppf
     i_s_i_a

and print_superclass_identifier_desc _pp_info ppf = function
  | s -> Lib_print.print_quoted_string ppf s

and print_arg_list pp_info ppf = function
  | i_a_i_a ->
    print_ast_node (print_arg_list_desc pp_info) pp_info ppf i_a_i_a

and print_arg_list_desc pp_info ppf = function
  | i_a_l -> Lib_print.print_List (print_arg pp_info) ppf i_a_l

and print_arg pp_info ppf = function
  | i_a_i_a -> print_ast_node (print_arg_desc pp_info) pp_info ppf i_a_i_a

and print_arg_desc pp_info ppf = function
  | Mtlb_ast.ArgExpression i_e ->
    Format.fprintf ppf "@[<1>%s@ " "ArgExpression";
    print_expression pp_info ppf i_e; Format.fprintf ppf "%,@]"
  | Mtlb_ast.ArgColon -> Format.fprintf ppf "%s" "ArgColon"
  | Mtlb_ast.ArgTilde -> Format.fprintf ppf "%s" "ArgTilde"

and print_oper_expr pp_info ppf = function
  | i_o_i_a ->
    print_ast_node (print_oper_expr_desc pp_info) pp_info ppf i_o_i_a

and print_oper_expr_desc pp_info ppf = function
  | Mtlb_ast.PrimaryExpr i_p ->
    Format.fprintf ppf "@[<1>%s@ " "PrimaryExpr";
    print_primary_expr pp_info ppf i_p; Format.fprintf ppf "%,@]"
  | Mtlb_ast.PostfixOp (s, i_o) ->
    Format.fprintf ppf "@[<1>%s@ " "PostfixOp";
    Format.fprintf ppf "%,@[<1>(@,"; Lib_print.print_quoted_string ppf s;
    Format.fprintf ppf "%,,@ "; print_oper_expr pp_info ppf i_o;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"
  | Mtlb_ast.IndexExpr (i_o, i_a, s, s0) ->
    Format.fprintf ppf "@[<1>%s@ " "IndexExpr";
    Format.fprintf ppf "%,@[<1>(@,"; print_oper_expr pp_info ppf i_o;
    Format.fprintf ppf "%,,@ "; print_arg_list pp_info ppf i_a;
    Format.fprintf ppf "%,,@ "; Lib_print.print_quoted_string ppf s;
    Format.fprintf ppf "%,,@ "; Lib_print.print_quoted_string ppf s0;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"
  | Mtlb_ast.IndirectRef (i_o, i_e) ->
    Format.fprintf ppf "@[<1>%s@ " "IndirectRef";
    Format.fprintf ppf "%,@[<1>(@,"; print_oper_expr pp_info ppf i_o;
    Format.fprintf ppf "%,,@ "; print_expression pp_info ppf i_e;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"
  | Mtlb_ast.IndirectRefU (i_o, i_i) ->
    Format.fprintf ppf "@[<1>%s@ " "IndirectRefU";
    Format.fprintf ppf "%,@[<1>(@,"; print_oper_expr pp_info ppf i_o;
    Format.fprintf ppf "%,,@ "; print_identifier pp_info ppf i_i;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"
  | Mtlb_ast.PrefixOpUnary (s, i_o) ->
    Format.fprintf ppf "@[<1>%s@ " "PrefixOpUnary";
    Format.fprintf ppf "%,@[<1>(@,"; Lib_print.print_quoted_string ppf s;
    Format.fprintf ppf "%,,@ "; print_oper_expr pp_info ppf i_o;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"
  | Mtlb_ast.BinaryOp (s, i_o, i_o0) ->
    Format.fprintf ppf "@[<1>%s@ " "BinaryOp";
    Format.fprintf ppf "%,@[<1>(@,"; Lib_print.print_quoted_string ppf s;
    Format.fprintf ppf "%,,@ "; print_oper_expr pp_info ppf i_o;
    Format.fprintf ppf "%,,@ "; print_oper_expr pp_info ppf i_o0;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"
  | Mtlb_ast.Op_stars (i_s, i_o, i_o0) ->
    Format.fprintf ppf "@[<1>%s@ " "Op_stars";
    Format.fprintf ppf "%,@[<1>(@,"; print_stars pp_info ppf i_s;
    Format.fprintf ppf "%,,@ "; print_oper_expr pp_info ppf i_o;
    Format.fprintf ppf "%,,@ "; print_oper_expr pp_info ppf i_o0;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"
  | Mtlb_ast.Op_divs (i_d, i_o, i_o0) ->
    Format.fprintf ppf "@[<1>%s@ " "Op_divs";
    Format.fprintf ppf "%,@[<1>(@,"; print_divs pp_info ppf i_d;
    Format.fprintf ppf "%,,@ "; print_oper_expr pp_info ppf i_o;
    Format.fprintf ppf "%,,@ "; print_oper_expr pp_info ppf i_o0;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"

and print_simple_expr pp_info ppf = function
  | i_s_i_a ->
    print_ast_node (print_simple_expr_desc pp_info) pp_info ppf i_s_i_a

and print_simple_expr_desc pp_info ppf = function
  | Mtlb_ast.ColonExpr i_o_l ->
    Format.fprintf ppf "@[<1>%s@ " "ColonExpr";
    Lib_print.print_List (print_oper_expr pp_info) ppf i_o_l;
    Format.fprintf ppf "%,@]"
  | Mtlb_ast.Op_compare (i_c, i_s, i_s0) ->
    Format.fprintf ppf "@[<1>%s@ " "Op_compare";
    Format.fprintf ppf "%,@[<1>(@,"; print_compare pp_info ppf i_c;
    Format.fprintf ppf "%,,@ "; print_simple_expr pp_info ppf i_s;
    Format.fprintf ppf "%,,@ "; print_simple_expr pp_info ppf i_s0;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"
  | Mtlb_ast.SexpBinaryOp (s, i_s, i_s0) ->
    Format.fprintf ppf "@[<1>%s@ " "SexpBinaryOp";
    Format.fprintf ppf "%,@[<1>(@,"; Lib_print.print_quoted_string ppf s;
    Format.fprintf ppf "%,,@ "; print_simple_expr pp_info ppf i_s;
    Format.fprintf ppf "%,,@ "; print_simple_expr pp_info ppf i_s0;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"
  | Mtlb_ast.BooleanOp (s, i_s, i_s0) ->
    Format.fprintf ppf "@[<1>%s@ " "BooleanOp";
    Format.fprintf ppf "%,@[<1>(@,"; Lib_print.print_quoted_string ppf s;
    Format.fprintf ppf "%,,@ "; print_simple_expr pp_info ppf i_s;
    Format.fprintf ppf "%,,@ "; print_simple_expr pp_info ppf i_s0;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"

and print_constant pp_info ppf = function
  | i_c_i_a ->
    print_ast_node (print_constant_desc pp_info) pp_info ppf i_c_i_a

and print_constant_desc pp_info ppf = function
  | Mtlb_ast.Constant (s, s0) ->
    Format.fprintf ppf "@[<1>%s@ " "Constant";
    Format.fprintf ppf "%,@[<1>(@,"; Lib_print.print_quoted_string ppf s;
    Format.fprintf ppf "%,,@ "; Lib_print.print_quoted_string ppf s0;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"
  | Mtlb_ast.String i_x ->
    Format.fprintf ppf "@[<1>%s@ " "String"; print_xstring pp_info ppf i_x;
    Format.fprintf ppf "%,@]"

and print_matrix pp_info ppf = function
  | i_m_i_a -> print_ast_node (print_matrix_desc pp_info) pp_info ppf i_m_i_a

and print_matrix_desc pp_info ppf = function
  | Mtlb_ast.EmptyMatrix -> Format.fprintf ppf "%s" "EmptyMatrix"
  | Mtlb_ast.Matrix i_c_l ->
    Format.fprintf ppf "@[<1>%s@ " "Matrix";
    Lib_print.print_List (print_cell_or_matrix_row pp_info) ppf i_c_l;
    Format.fprintf ppf "%,@]"

and print_cells pp_info ppf = function
  | i_c_i_a -> print_ast_node (print_cells_desc pp_info) pp_info ppf i_c_i_a

and print_cells_desc pp_info ppf = function
  | Mtlb_ast.EmptyCells -> Format.fprintf ppf "%s" "EmptyCells"
  | Mtlb_ast.Cells i_c_l ->
    Format.fprintf ppf "@[<1>%s@ " "Cells";
    Lib_print.print_List (print_cell_or_matrix_row pp_info) ppf i_c_l;
    Format.fprintf ppf "%,@]"

and print_cell_or_matrix_row pp_info ppf = function
  | i_c_i_a ->
    print_ast_node (print_cell_or_matrix_row_desc pp_info) pp_info ppf
     i_c_i_a

and print_cell_or_matrix_row_desc pp_info ppf = function
  | i_a -> print_arg_list pp_info ppf i_a

and print_fcn_handle pp_info ppf = function
  | i_f_i_a ->
    print_ast_node (print_fcn_handle_desc pp_info) pp_info ppf i_f_i_a

and print_fcn_handle_desc _pp_info ppf = function
  | Mtlb_ast.FcnHandle s ->
    Format.fprintf ppf "@[<1>%s@ " "FcnHandle";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"

and print_param_list pp_info ppf = function
  | i_p_i_a ->
    print_ast_node (print_param_list_desc pp_info) pp_info ppf i_p_i_a

and print_param_list_desc pp_info ppf = function
  | Mtlb_ast.EmptyParamList -> Format.fprintf ppf "%s" "EmptyParamList"
  | Mtlb_ast.ParamList i_d_l ->
    Format.fprintf ppf "@[<1>%s@ " "ParamList";
    Lib_print.print_List (print_decl2 pp_info) ppf i_d_l;
    Format.fprintf ppf "%,@]"

and print_assign_lhs pp_info ppf = function
  | i_a_i_a ->
    print_ast_node (print_assign_lhs_desc pp_info) pp_info ppf i_a_i_a

and print_assign_lhs_desc pp_info ppf = function
  | Mtlb_ast.LhsSimple i_s ->
    Format.fprintf ppf "@[<1>%s@ " "LhsSimple";
    print_simple_expr pp_info ppf i_s; Format.fprintf ppf "%,@]"
  | Mtlb_ast.LhsArgs i_e ->
    Format.fprintf ppf "@[<1>%s@ " "LhsArgs"; print_exprs pp_info ppf i_e;
    Format.fprintf ppf "%,@]"

and print_assign_expr pp_info ppf = function
  | i_a_i_a ->
    print_ast_node (print_assign_expr_desc pp_info) pp_info ppf i_a_i_a

and print_assign_expr_desc pp_info ppf = function
  | Mtlb_ast.Assign (s, i_a, i_e) ->
    Format.fprintf ppf "@[<1>%s@ " "Assign"; Format.fprintf ppf "%,@[<1>(@,";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,,@ ";
    print_assign_lhs pp_info ppf i_a; Format.fprintf ppf "%,,@ ";
    print_expression pp_info ppf i_e; Format.fprintf ppf "%,@,)@]";
    Format.fprintf ppf "%,@]"

and print_declaration pp_info ppf = function
  | i_d_i_a ->
    print_ast_node (print_declaration_desc pp_info) pp_info ppf i_d_i_a

and print_declaration_desc pp_info ppf = function
  | Mtlb_ast.Global i_d_l ->
    Format.fprintf ppf "@[<1>%s@ " "Global";
    Lib_print.print_List (print_decl2 pp_info) ppf i_d_l;
    Format.fprintf ppf "%,@]"
  | Mtlb_ast.Static i_d_l ->
    Format.fprintf ppf "@[<1>%s@ " "Static";
    Lib_print.print_List (print_decl2 pp_info) ppf i_d_l;
    Format.fprintf ppf "%,@]"

and print_decl2 pp_info ppf = function
  | i_d_i_a -> print_ast_node (print_decl2_desc pp_info) pp_info ppf i_d_i_a

and print_decl2_desc pp_info ppf = function
  | Mtlb_ast.Declare i_i ->
    Format.fprintf ppf "@[<1>%s@ " "Declare";
    print_identifier pp_info ppf i_i; Format.fprintf ppf "%,@]"
  | Mtlb_ast.DeclareSet (i_i, i_e) ->
    Format.fprintf ppf "@[<1>%s@ " "DeclareSet";
    Format.fprintf ppf "%,@[<1>(@,"; print_identifier pp_info ppf i_i;
    Format.fprintf ppf "%,,@ "; print_expression pp_info ppf i_e;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"
  | Mtlb_ast.MagicTilde -> Format.fprintf ppf "%s" "MagicTilde"

and print_case_list pp_info ppf = function
  | i_c_i_a ->
    print_ast_node (print_case_list_desc pp_info) pp_info ppf i_c_i_a

and print_case_list_desc pp_info ppf = function
  | Mtlb_ast.Nocase -> Format.fprintf ppf "%s" "Nocase"
  | Mtlb_ast.DefaultCase i_d ->
    Format.fprintf ppf "@[<1>%s@ " "DefaultCase";
    print_default_case pp_info ppf i_d; Format.fprintf ppf "%,@]"
  | Mtlb_ast.Cases i_s_l ->
    Format.fprintf ppf "@[<1>%s@ " "Cases";
    Lib_print.print_List (print_switch_case pp_info) ppf i_s_l;
    Format.fprintf ppf "%,@]"
  | Mtlb_ast.CasesOther (i_s_l, i_d) ->
    Format.fprintf ppf "@[<1>%s@ " "CasesOther";
    Format.fprintf ppf "%,@[<1>(@,";
    Lib_print.print_List (print_switch_case pp_info) ppf i_s_l;
    Format.fprintf ppf "%,,@ "; print_default_case pp_info ppf i_d;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"

and print_switch_case pp_info ppf = function
  | i_s_i_a ->
    print_ast_node (print_switch_case_desc pp_info) pp_info ppf i_s_i_a

and print_switch_case_desc pp_info ppf = function
  | Mtlb_ast.Case (i_o, i_o0, i_o1) ->
    Format.fprintf ppf "@[<1>%s@ " "Case"; Format.fprintf ppf "%,@[<1>(@,";
    print_opt_list pp_info ppf i_o; Format.fprintf ppf "%,,@ ";
    print_opt_list pp_info ppf i_o0; Format.fprintf ppf "%,,@ ";
    print_opt_list pp_info ppf i_o1; Format.fprintf ppf "%,@,)@]";
    Format.fprintf ppf "%,@]"

and print_default_case pp_info ppf = function
  | i_d_i_a ->
    print_ast_node (print_default_case_desc pp_info) pp_info ppf i_d_i_a

and print_default_case_desc pp_info ppf = function
  | Mtlb_ast.Otherwize i_o ->
    Format.fprintf ppf "@[<1>%s@ " "Otherwize";
    print_opt_list pp_info ppf i_o; Format.fprintf ppf "%,@]"

and print_opt_list pp_info ppf = function
  | i_o_i_a ->
    print_ast_node (print_opt_list_desc pp_info) pp_info ppf i_o_i_a

and print_opt_list_desc pp_info ppf = function
  | i_e_l -> Lib_print.print_List (print_exprs pp_info) ppf i_e_l

and print_if_command pp_info ppf = function
  | i_i_i_a ->
    print_ast_node (print_if_command_desc pp_info) pp_info ppf i_i_i_a

and print_if_command_desc pp_info ppf = function
  | Mtlb_ast.IfCmd i_i_l ->
    Format.fprintf ppf "@[<1>%s@ " "IfCmd";
    Lib_print.print_List (print_if_cmd pp_info) ppf i_i_l;
    Format.fprintf ppf "%,@]"
  | Mtlb_ast.IfCmdWithElse (i_i_l, i_e) ->
    Format.fprintf ppf "@[<1>%s@ " "IfCmdWithElse";
    Format.fprintf ppf "%,@[<1>(@,";
    Lib_print.print_List (print_if_cmd pp_info) ppf i_i_l;
    Format.fprintf ppf "%,,@ "; print_else_clause pp_info ppf i_e;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"

and print_if_cmd pp_info ppf = function
  | i_i_i_a -> print_ast_node (print_if_cmd_desc pp_info) pp_info ppf i_i_i_a

and print_if_cmd_desc pp_info ppf = function
  | Mtlb_ast.If (i_o, i_o0, i_o1) ->
    Format.fprintf ppf "@[<1>%s@ " "If"; Format.fprintf ppf "%,@[<1>(@,";
    print_opt_list pp_info ppf i_o; Format.fprintf ppf "%,,@ ";
    print_opt_list pp_info ppf i_o0; Format.fprintf ppf "%,,@ ";
    print_opt_list pp_info ppf i_o1; Format.fprintf ppf "%,@,)@]";
    Format.fprintf ppf "%,@]"
  | Mtlb_ast.ElseIf (i_o, i_o0, i_o1) ->
    Format.fprintf ppf "@[<1>%s@ " "ElseIf"; Format.fprintf ppf "%,@[<1>(@,";
    print_opt_list pp_info ppf i_o; Format.fprintf ppf "%,,@ ";
    print_opt_list pp_info ppf i_o0; Format.fprintf ppf "%,,@ ";
    print_opt_list pp_info ppf i_o1; Format.fprintf ppf "%,@,)@]";
    Format.fprintf ppf "%,@]"

and print_else_clause pp_info ppf = function
  | i_e_i_a ->
    print_ast_node (print_else_clause_desc pp_info) pp_info ppf i_e_i_a

and print_else_clause_desc pp_info ppf = function
  | Mtlb_ast.Else i_o ->
    Format.fprintf ppf "@[<1>%s@ " "Else"; print_opt_list pp_info ppf i_o;
    Format.fprintf ppf "%,@]"

and print_loop_command pp_info ppf = function
  | i_l_i_a ->
    print_ast_node (print_loop_command_desc pp_info) pp_info ppf i_l_i_a

and print_loop_command_desc pp_info ppf = function
  | Mtlb_ast.WhileCommand (i_o, i_o0, i_o1) ->
    Format.fprintf ppf "@[<1>%s@ " "WhileCommand";
    Format.fprintf ppf "%,@[<1>(@,"; print_opt_list pp_info ppf i_o;
    Format.fprintf ppf "%,,@ "; print_opt_list pp_info ppf i_o0;
    Format.fprintf ppf "%,,@ "; print_opt_list pp_info ppf i_o1;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"
  | Mtlb_ast.DoUntilCommand (i_o, i_e) ->
    Format.fprintf ppf "@[<1>%s@ " "DoUntilCommand";
    Format.fprintf ppf "%,@[<1>(@,"; print_opt_list pp_info ppf i_o;
    Format.fprintf ppf "%,,@ "; print_expression pp_info ppf i_e;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"
  | Mtlb_ast.ForCommand (i_o, i_o0, i_o1) ->
    Format.fprintf ppf "@[<1>%s@ " "ForCommand";
    Format.fprintf ppf "%,@[<1>(@,"; print_opt_list pp_info ppf i_o;
    Format.fprintf ppf "%,,@ "; print_opt_list pp_info ppf i_o0;
    Format.fprintf ppf "%,,@ "; print_opt_list pp_info ppf i_o1;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"

and print_except_command pp_info ppf = function
  | i_e_i_a ->
    print_ast_node (print_except_command_desc pp_info) pp_info ppf i_e_i_a

and print_except_command_desc pp_info ppf = function
  | Mtlb_ast.UnwindCommand (i_o, i_o0) ->
    Format.fprintf ppf "@[<1>%s@ " "UnwindCommand";
    Format.fprintf ppf "%,@[<1>(@,"; print_opt_list pp_info ppf i_o;
    Format.fprintf ppf "%,,@ "; print_opt_list pp_info ppf i_o0;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"
  | Mtlb_ast.TryCatchCommand (i_o, i_o0) ->
    Format.fprintf ppf "@[<1>%s@ " "TryCatchCommand";
    Format.fprintf ppf "%,@[<1>(@,"; print_opt_list pp_info ppf i_o;
    Format.fprintf ppf "%,,@ "; print_opt_list pp_info ppf i_o0;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"
  | Mtlb_ast.TryCommand i_o ->
    Format.fprintf ppf "@[<1>%s@ " "TryCommand";
    print_opt_list pp_info ppf i_o; Format.fprintf ppf "%,@]"

and print_mfunction pp_info ppf = function
  | i_m_i_a ->
    print_ast_node (print_mfunction_desc pp_info) pp_info ppf i_m_i_a

and print_mfunction_desc pp_info ppf = function
  | Mtlb_ast.FunctionNoRet (i_i, i_b) ->
    Format.fprintf ppf "@[<1>%s@ " "FunctionNoRet";
    Format.fprintf ppf "%,@[<1>(@,"; print_identifier pp_info ppf i_i;
    Format.fprintf ppf "%,,@ "; print_body pp_info ppf i_b;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"
  | Mtlb_ast.Function (i_r, i_i, i_b) ->
    Format.fprintf ppf "@[<1>%s@ " "Function";
    Format.fprintf ppf "%,@[<1>(@,"; print_return_list pp_info ppf i_r;
    Format.fprintf ppf "%,,@ "; print_identifier pp_info ppf i_i;
    Format.fprintf ppf "%,,@ "; print_body pp_info ppf i_b;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"

and print_body pp_info ppf = function
  | i_b_i_a -> print_ast_node (print_body_desc pp_info) pp_info ppf i_b_i_a

and print_body_desc pp_info ppf = function
  | Mtlb_ast.Body (i_p, i_o, i_e) ->
    Format.fprintf ppf "@[<1>%s@ " "Body"; Format.fprintf ppf "%,@[<1>(@,";
    print_param_list pp_info ppf i_p; Format.fprintf ppf "%,,@ ";
    print_opt_list pp_info ppf i_o; Format.fprintf ppf "%,,@ ";
    print_endfun pp_info ppf i_e; Format.fprintf ppf "%,@,)@]";
    Format.fprintf ppf "%,@]"
  | Mtlb_ast.SimpleBody (i_o, i_e) ->
    Format.fprintf ppf "@[<1>%s@ " "SimpleBody";
    Format.fprintf ppf "%,@[<1>(@,"; print_opt_list pp_info ppf i_o;
    Format.fprintf ppf "%,,@ "; print_endfun pp_info ppf i_e;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"

and print_endfun pp_info ppf = function
  | i_e_i_a -> print_ast_node (print_endfun_desc pp_info) pp_info ppf i_e_i_a

and print_endfun_desc _pp_info ppf = function
  | Mtlb_ast.End_fun -> Format.fprintf ppf "%s" "End_fun"
  | Mtlb_ast.Eof_fun -> Format.fprintf ppf "%s" "Eof_fun"

and print_return_list pp_info ppf = function
  | i_r_i_a ->
    print_ast_node (print_return_list_desc pp_info) pp_info ppf i_r_i_a

and print_return_list_desc pp_info ppf = function
  | Mtlb_ast.EmptyReturn -> Format.fprintf ppf "%s" "EmptyReturn"
  | Mtlb_ast.Return i_i_l ->
    Format.fprintf ppf "@[<1>%s@ " "Return";
    Lib_print.print_List (print_identifier pp_info) ppf i_i_l;
    Format.fprintf ppf "%,@]"

and print_compare pp_info ppf = function
  | i_c_i_a ->
    print_ast_node (print_compare_desc pp_info) pp_info ppf i_c_i_a

and print_compare_desc pp_info ppf = function
  | (i_o, s) ->
    Format.fprintf ppf "%,@[<1>(@,"; print_op_compare_desc pp_info ppf i_o;
    Format.fprintf ppf "%,,@ "; Lib_print.print_quoted_string ppf s;
    Format.fprintf ppf "%,@,)@]"

and print_op_compare_desc _pp_info ppf = function
  | Mtlb_ast.Lt -> Format.fprintf ppf "%s" "Lt"
  | Mtlb_ast.Le -> Format.fprintf ppf "%s" "Le"
  | Mtlb_ast.Eq -> Format.fprintf ppf "%s" "Eq"
  | Mtlb_ast.Ne -> Format.fprintf ppf "%s" "Ne"
  | Mtlb_ast.Ge -> Format.fprintf ppf "%s" "Ge"
  | Mtlb_ast.Gt -> Format.fprintf ppf "%s" "Gt"

and print_stars pp_info ppf = function
  | i_s_i_a -> print_ast_node (print_stars_desc pp_info) pp_info ppf i_s_i_a

and print_stars_desc pp_info ppf = function
  | (i_o, s) ->
    Format.fprintf ppf "%,@[<1>(@,"; print_op_stars_desc pp_info ppf i_o;
    Format.fprintf ppf "%,,@ "; Lib_print.print_quoted_string ppf s;
    Format.fprintf ppf "%,@,)@]"

and print_op_stars_desc _pp_info ppf = function
  | Mtlb_ast.Star -> Format.fprintf ppf "%s" "Star"
  | Mtlb_ast.Dot_star -> Format.fprintf ppf "%s" "Dot_star"

and print_divs pp_info ppf = function
  | i_d_i_a -> print_ast_node (print_divs_desc pp_info) pp_info ppf i_d_i_a

and print_divs_desc pp_info ppf = function
  | (i_o, s) ->
    Format.fprintf ppf "%,@[<1>(@,"; print_op_divs_desc pp_info ppf i_o;
    Format.fprintf ppf "%,,@ "; Lib_print.print_quoted_string ppf s;
    Format.fprintf ppf "%,@,)@]"

and print_op_divs_desc _pp_info ppf = function
  | Mtlb_ast.Slash -> Format.fprintf ppf "%s" "Slash"
  | Mtlb_ast.Bslash -> Format.fprintf ppf "%s" "Bslash"
  | Mtlb_ast.Dot_slash -> Format.fprintf ppf "%s" "Dot_slash"
  | Mtlb_ast.Dot_bslash -> Format.fprintf ppf "%s" "Dot_bslash"
;;

(* End of ocamlprintc-3.3+dev4 generated code *)
