(* Beginning of ocamlprintc-3.3+dev4 generated code *)

let print_xml_name ppf = function | s -> Lib_print.print_quoted_string ppf s
;;

let print_space ppf = function | s -> Lib_print.print_quoted_string ppf s
;;

let print_att_value_text ppf = function
  | s -> Lib_print.print_quoted_string ppf s
;;

let print_char_data_text ppf = function
  | s -> Lib_print.print_quoted_string ppf s
;;

let print_comment ppf = function | s -> Lib_print.print_quoted_string ppf s
;;

let print_instrs ppf = function | s -> Lib_print.print_quoted_string ppf s
;;

let print_system_literal ppf = function
  | s -> Lib_print.print_quoted_string ppf s
;;

let print_pubid_literal ppf = function
  | s -> Lib_print.print_quoted_string ppf s
;;

let print_cdata ppf = function | s -> Lib_print.print_quoted_string ppf s
;;

let print_version_number ppf = function
  | s -> Lib_print.print_quoted_string ppf s
;;

let print_encoding_name ppf = function
  | s -> Lib_print.print_quoted_string ppf s
;;

let print_nm_token ppf = function | s -> Lib_print.print_quoted_string ppf s
;;

let print_entity_value ppf = function
  | s -> Lib_print.print_quoted_string ppf s
;;

let print_list2 pp_a ppf = function
  | (a, a_u_t) ->
    Format.fprintf ppf "%,@[<1>(@,"; pp_a ppf a; Format.fprintf ppf "%,,@ ";
    Ulist1_print.print_t pp_a ppf a_u_t; Format.fprintf ppf "%,@,)@]"
;;

let rec print_document ppf = function
  | { Xml_ast.prolog = p; Xml_ast.element = e; Xml_ast.misc_star = m; } ->
    Format.fprintf ppf "%,@[<1>{@,"; Format.fprintf ppf "%,@[<1>prolog =@ ";
    print_prolog ppf p; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>element =@ "; print_element ppf e;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@[<1>misc_star =@ ";
    print_misc_star ppf m; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"

and print_prolog ppf = function
  | {
      Xml_ast.xml_decl = x_o;
      Xml_ast.xml_misc_star = m;
      Xml_ast.xml_doc_type_decl = d_o;
      Xml_ast.xml_misc_star_trailing = m0;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>xml_decl =@ ";
    Lib_print.print_Option print_xml_decl ppf x_o;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>xml_misc_star =@ "; print_misc_star ppf m;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>xml_doc_type_decl =@ ";
    Lib_print.print_Option print_doc_type_decl ppf d_o;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>xml_misc_star_trailing =@ ";
    print_misc_star ppf m0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"

and print_xml_decl ppf = function
  | {
      Xml_ast.xml_version_info = v;
      Xml_ast.xml_encoding_decl = e_o;
      Xml_ast.xml_standalone_decl = s_o;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>xml_version_info =@ ";
    print_version_number ppf v; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>xml_encoding_decl =@ ";
    Lib_print.print_Option print_encoding_name ppf e_o;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>xml_standalone_decl =@ ";
    Lib_print.print_Option print_standalone_decl ppf s_o;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@,}@]"

and print_standalone_decl ppf = function
  | Xml_ast.Standalone -> Format.fprintf ppf "%s" "Standalone"
  | Xml_ast.Not_standalone -> Format.fprintf ppf "%s" "Not_standalone"

and print_element ppf = function
  | Xml_ast.Empty_element_tag t ->
    Format.fprintf ppf "@[<1>%s@ " "Empty_element_tag"; print_tag ppf t;
    Format.fprintf ppf "%,@]"
  | Xml_ast.Content_element_tag (t, e) ->
    Format.fprintf ppf "@[<1>%s@ " "Content_element_tag";
    Format.fprintf ppf "%,@[<1>(@,"; print_tag ppf t;
    Format.fprintf ppf "%,,@ "; print_element_content ppf e;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"

and print_tag ppf = function
  | { Xml_ast.tag_name = x; Xml_ast.tag_attributes = t_l; } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>tag_name =@ "; print_xml_name ppf x;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>tag_attributes =@ ";
    Lib_print.print_List print_tag_attribute ppf t_l;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@,}@]"

and print_tag_attribute ppf = function
  | { Xml_ast.tag_attribute_name = x; Xml_ast.tag_attribute_value = a; } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>tag_attribute_name =@ "; print_xml_name ppf x;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>tag_attribute_value =@ ";
    print_att_value ppf a; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"

and print_att_value ppf = function
  | a_l -> Lib_print.print_List print_att_value_elem ppf a_l

and print_att_value_elem ppf = function
  | Xml_ast.Att_value_text a ->
    Format.fprintf ppf "@[<1>%s@ " "Att_value_text";
    print_att_value_text ppf a; Format.fprintf ppf "%,@]"
  | Xml_ast.Att_value_reference r ->
    Format.fprintf ppf "@[<1>%s@ " "Att_value_reference";
    print_reference ppf r; Format.fprintf ppf "%,@]"

and print_reference ppf = function
  | Xml_ast.Char_ref i ->
    Format.fprintf ppf "@[<1>%s@ " "Char_ref";
    Lib_print.print_quoted_int32 ppf i; Format.fprintf ppf "%,@]"
  | Xml_ast.Entity_ref x ->
    Format.fprintf ppf "@[<1>%s@ " "Entity_ref"; print_xml_name ppf x;
    Format.fprintf ppf "%,@]"

and print_char_data ppf = function
  | Xml_ast.Char_data c ->
    Format.fprintf ppf "@[<1>%s@ " "Char_data"; print_char_data_text ppf c;
    Format.fprintf ppf "%,@]"

and print_element_content ppf = function
  | Xml_ast.Element_content (c_o, t_t_c_o_l) ->
    Format.fprintf ppf "@[<1>%s@ " "Element_content";
    Format.fprintf ppf "%,@[<1>(@,";
    Lib_print.print_Option print_char_data ppf c_o;
    Format.fprintf ppf "%,,@ ";
    Lib_print.print_List
     ((fun ppf (t, c_o0) ->
       Format.fprintf ppf "%,@[<1>(@,"; print_tag_child ppf t;
       Format.fprintf ppf "%,,@ ";
       Lib_print.print_Option print_char_data ppf c_o0;
       Format.fprintf ppf "%,@,)@]")
     ) ppf t_t_c_o_l;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"

and print_tag_child ppf = function
  | Xml_ast.Child_element e ->
    Format.fprintf ppf "@[<1>%s@ " "Child_element"; print_element ppf e;
    Format.fprintf ppf "%,@]"
  | Xml_ast.Child_cd_sect c ->
    Format.fprintf ppf "@[<1>%s@ " "Child_cd_sect"; print_cdata ppf c;
    Format.fprintf ppf "%,@]"
  | Xml_ast.Child_pi p ->
    Format.fprintf ppf "@[<1>%s@ " "Child_pi"; print_pi ppf p;
    Format.fprintf ppf "%,@]"
  | Xml_ast.Child_comment c ->
    Format.fprintf ppf "@[<1>%s@ " "Child_comment"; print_comment ppf c;
    Format.fprintf ppf "%,@]"
  | Xml_ast.Child_reference r ->
    Format.fprintf ppf "@[<1>%s@ " "Child_reference"; print_reference ppf r;
    Format.fprintf ppf "%,@]"

and print_misc_star ppf = function
  | m_l -> Lib_print.print_List print_misc ppf m_l

and print_misc ppf = function
  | Xml_ast.Misc_comment c ->
    Format.fprintf ppf "@[<1>%s@ " "Misc_comment"; print_comment ppf c;
    Format.fprintf ppf "%,@]"
  | Xml_ast.Misc_pi p ->
    Format.fprintf ppf "@[<1>%s@ " "Misc_pi"; print_pi ppf p;
    Format.fprintf ppf "%,@]"
  | Xml_ast.Misc_space s ->
    Format.fprintf ppf "@[<1>%s@ " "Misc_space"; print_space ppf s;
    Format.fprintf ppf "%,@]"

and print_pi ppf = function
  | { Xml_ast.pi_target = x; Xml_ast.pi_instrs = i; } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>pi_target =@ "; print_xml_name ppf x;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@[<1>pi_instrs =@ ";
    print_instrs ppf i; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"

and print_doc_type_decl ppf = function
  | {
      Xml_ast.doctype_name = x;
      Xml_ast.external_id = e_o;
      Xml_ast.int_subset = i_o;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>doctype_name =@ "; print_xml_name ppf x;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>external_id =@ ";
    Lib_print.print_Option print_external_id ppf e_o;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@[<1>int_subset =@ ";
    Lib_print.print_Option print_int_subset ppf i_o;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@,}@]"

and print_external_id ppf = function
  | Xml_ast.System s ->
    Format.fprintf ppf "@[<1>%s@ " "System"; print_system_literal ppf s;
    Format.fprintf ppf "%,@]"
  | Xml_ast.Public (p, s) ->
    Format.fprintf ppf "@[<1>%s@ " "Public"; Format.fprintf ppf "%,@[<1>(@,";
    print_pubid_literal ppf p; Format.fprintf ppf "%,,@ ";
    print_system_literal ppf s; Format.fprintf ppf "%,@,)@]";
    Format.fprintf ppf "%,@]"

and print_public_id ppf = function | p -> print_pubid_literal ppf p

and print_int_subset ppf = function
  | i_l -> Lib_print.print_List print_int_subset_elem ppf i_l

and print_int_subset_elem ppf = function
  | Xml_ast.Markup_decl m ->
    Format.fprintf ppf "@[<1>%s@ " "Markup_decl"; print_markup_decl ppf m;
    Format.fprintf ppf "%,@]"
  | Xml_ast.Sep_decl s ->
    Format.fprintf ppf "@[<1>%s@ " "Sep_decl"; print_sep_decl ppf s;
    Format.fprintf ppf "%,@]"

and print_sep_decl ppf = function
  | Xml_ast.Pe_reference_decl x ->
    Format.fprintf ppf "@[<1>%s@ " "Pe_reference_decl"; print_xml_name ppf x;
    Format.fprintf ppf "%,@]"
  | Xml_ast.Space_decl s ->
    Format.fprintf ppf "@[<1>%s@ " "Space_decl"; print_space ppf s;
    Format.fprintf ppf "%,@]"

and print_notation_id ppf = function
  | Xml_ast.External_id e ->
    Format.fprintf ppf "@[<1>%s@ " "External_id"; print_external_id ppf e;
    Format.fprintf ppf "%,@]"
  | Xml_ast.Public_id p ->
    Format.fprintf ppf "@[<1>%s@ " "Public_id"; print_public_id ppf p;
    Format.fprintf ppf "%,@]"

and print_markup_decl ppf = function
  | Xml_ast.Element_decl (x, c) ->
    Format.fprintf ppf "@[<1>%s@ " "Element_decl";
    Format.fprintf ppf "%,@[<1>(@,"; print_xml_name ppf x;
    Format.fprintf ppf "%,,@ "; print_content_spec ppf c;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"
  | Xml_ast.Attlist_decl (x, a_l) ->
    Format.fprintf ppf "@[<1>%s@ " "Attlist_decl";
    Format.fprintf ppf "%,@[<1>(@,"; print_xml_name ppf x;
    Format.fprintf ppf "%,,@ "; Lib_print.print_List print_att_def ppf a_l;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"
  | Xml_ast.Entity_decl e ->
    Format.fprintf ppf "@[<1>%s@ " "Entity_decl"; print_entity_decl ppf e;
    Format.fprintf ppf "%,@]"
  | Xml_ast.Notation_decl (x, n) ->
    Format.fprintf ppf "@[<1>%s@ " "Notation_decl";
    Format.fprintf ppf "%,@[<1>(@,"; print_xml_name ppf x;
    Format.fprintf ppf "%,,@ "; print_notation_id ppf n;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"
  | Xml_ast.Pi_decl p ->
    Format.fprintf ppf "@[<1>%s@ " "Pi_decl"; print_pi ppf p;
    Format.fprintf ppf "%,@]"
  | Xml_ast.Comment_decl c ->
    Format.fprintf ppf "@[<1>%s@ " "Comment_decl"; print_comment ppf c;
    Format.fprintf ppf "%,@]"

and print_att_def ppf = function
  | {
      Xml_ast.att_def_name = x;
      Xml_ast.att_def_type = a;
      Xml_ast.att_def_default = a0;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>att_def_name =@ "; print_xml_name ppf x;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>att_def_type =@ "; print_att_type ppf a;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>att_def_default =@ ";
    print_att_default ppf a0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"

and print_att_type ppf = function
  | Xml_ast.String_type -> Format.fprintf ppf "%s" "String_type"
  | Xml_ast.Tokenized_type t ->
    Format.fprintf ppf "@[<1>%s@ " "Tokenized_type";
    print_tokenized_type ppf t; Format.fprintf ppf "%,@]"
  | Xml_ast.Enumerated_type e ->
    Format.fprintf ppf "@[<1>%s@ " "Enumerated_type";
    print_enumerated_type ppf e; Format.fprintf ppf "%,@]"

and print_tokenized_type ppf = function
  | Xml_ast.Id_type -> Format.fprintf ppf "%s" "Id_type"
  | Xml_ast.Idref_type -> Format.fprintf ppf "%s" "Idref_type"
  | Xml_ast.Idrefs_type -> Format.fprintf ppf "%s" "Idrefs_type"
  | Xml_ast.Entity_type -> Format.fprintf ppf "%s" "Entity_type"
  | Xml_ast.Entities_type -> Format.fprintf ppf "%s" "Entities_type"
  | Xml_ast.Nmtoken_type -> Format.fprintf ppf "%s" "Nmtoken_type"
  | Xml_ast.Nmtokens_type -> Format.fprintf ppf "%s" "Nmtokens_type"

and print_enumerated_type ppf = function
  | Xml_ast.Notation_type (x, x_l) ->
    Format.fprintf ppf "@[<1>%s@ " "Notation_type";
    Format.fprintf ppf "%,@[<1>(@,"; print_xml_name ppf x;
    Format.fprintf ppf "%,,@ "; Lib_print.print_List print_xml_name ppf x_l;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"
  | Xml_ast.Enumeration_type (n, n_l) ->
    Format.fprintf ppf "@[<1>%s@ " "Enumeration_type";
    Format.fprintf ppf "%,@[<1>(@,"; print_nm_token ppf n;
    Format.fprintf ppf "%,,@ "; Lib_print.print_List print_nm_token ppf n_l;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"

and print_att_default ppf = function
  | Xml_ast.Required -> Format.fprintf ppf "%s" "Required"
  | Xml_ast.Implied -> Format.fprintf ppf "%s" "Implied"
  | Xml_ast.Att_value a ->
    Format.fprintf ppf "@[<1>%s@ " "Att_value"; print_att_value ppf a;
    Format.fprintf ppf "%,@]"
  | Xml_ast.Fixed_att_value a ->
    Format.fprintf ppf "@[<1>%s@ " "Fixed_att_value"; print_att_value ppf a;
    Format.fprintf ppf "%,@]"

and print_entity_decl ppf = function
  | Xml_ast.Ge_decl (x, g) ->
    Format.fprintf ppf "@[<1>%s@ " "Ge_decl";
    Format.fprintf ppf "%,@[<1>(@,"; print_xml_name ppf x;
    Format.fprintf ppf "%,,@ "; print_gentity_def ppf g;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"
  | Xml_ast.Pe_decl (x, p) ->
    Format.fprintf ppf "@[<1>%s@ " "Pe_decl";
    Format.fprintf ppf "%,@[<1>(@,"; print_xml_name ppf x;
    Format.fprintf ppf "%,,@ "; print_pentity_def ppf p;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"

and print_gentity_def ppf = function
  | Xml_ast.Gentity_value e ->
    Format.fprintf ppf "@[<1>%s@ " "Gentity_value"; print_entity_value ppf e;
    Format.fprintf ppf "%,@]"
  | Xml_ast.Gentity_external_id (e, n_o) ->
    Format.fprintf ppf "@[<1>%s@ " "Gentity_external_id";
    Format.fprintf ppf "%,@[<1>(@,"; print_external_id ppf e;
    Format.fprintf ppf "%,,@ ";
    Lib_print.print_Option print_ndata_decl ppf n_o;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"

and print_ndata_decl ppf = function | x -> print_xml_name ppf x

and print_pentity_def ppf = function
  | Xml_ast.Pentity_value e ->
    Format.fprintf ppf "@[<1>%s@ " "Pentity_value"; print_entity_value ppf e;
    Format.fprintf ppf "%,@]"
  | Xml_ast.Pentity_external_id e ->
    Format.fprintf ppf "@[<1>%s@ " "Pentity_external_id";
    print_external_id ppf e; Format.fprintf ppf "%,@]"

and print_content_spec ppf = function
  | Xml_ast.Content_spec_empty ->
    Format.fprintf ppf "%s" "Content_spec_empty"
  | Xml_ast.Content_spec_any -> Format.fprintf ppf "%s" "Content_spec_any"
  | Xml_ast.Content_spec_mixed c ->
    Format.fprintf ppf "@[<1>%s@ " "Content_spec_mixed";
    print_content_spec_mixed ppf c; Format.fprintf ppf "%,@]"
  | Xml_ast.Content_spec_children c ->
    Format.fprintf ppf "@[<1>%s@ " "Content_spec_children";
    print_content_spec_children ppf c; Format.fprintf ppf "%,@]"

and print_cp_choice ppf = function
  | (c, c_l) ->
    Format.fprintf ppf "%,@[<1>(@,"; print_content_spec_mod ppf c;
    Format.fprintf ppf "%,,@ ";
    print_list2 print_content_spec_particle ppf c_l;
    Format.fprintf ppf "%,@,)@]"

and print_cp_seq ppf = function
  | (c, c_u_t) ->
    Format.fprintf ppf "%,@[<1>(@,"; print_content_spec_mod ppf c;
    Format.fprintf ppf "%,,@ ";
    Ulist1_print.print_t print_content_spec_particle ppf c_u_t;
    Format.fprintf ppf "%,@,)@]"

and print_cp_name ppf = function
  | (c, x) ->
    Format.fprintf ppf "%,@[<1>(@,"; print_content_spec_mod ppf c;
    Format.fprintf ppf "%,,@ "; print_xml_name ppf x;
    Format.fprintf ppf "%,@,)@]"

and print_content_spec_children ppf = function
  | Xml_ast.Content_spec_choice c ->
    Format.fprintf ppf "@[<1>%s@ " "Content_spec_choice";
    print_cp_choice ppf c; Format.fprintf ppf "%,@]"
  | Xml_ast.Content_spec_seq c ->
    Format.fprintf ppf "@[<1>%s@ " "Content_spec_seq"; print_cp_seq ppf c;
    Format.fprintf ppf "%,@]"

and print_content_spec_particle ppf = function
  | Xml_ast.CP_name c ->
    Format.fprintf ppf "@[<1>%s@ " "CP_name"; print_cp_name ppf c;
    Format.fprintf ppf "%,@]"
  | Xml_ast.CP_choice c ->
    Format.fprintf ppf "@[<1>%s@ " "CP_choice"; print_cp_choice ppf c;
    Format.fprintf ppf "%,@]"
  | Xml_ast.CP_seq c ->
    Format.fprintf ppf "@[<1>%s@ " "CP_seq"; print_cp_seq ppf c;
    Format.fprintf ppf "%,@]"

and print_content_spec_mixed ppf = function
  | Xml_ast.PCData -> Format.fprintf ppf "%s" "PCData"
  | Xml_ast.PCData_empty -> Format.fprintf ppf "%s" "PCData_empty"
  | Xml_ast.PCData_alternatives x_l ->
    Format.fprintf ppf "@[<1>%s@ " "PCData_alternatives";
    Lib_print.print_List print_xml_name ppf x_l; Format.fprintf ppf "%,@]"
  | Xml_ast.PCData_alternatives_PEReferences x_l ->
    Format.fprintf ppf "@[<1>%s@ " "PCData_alternatives_PEReferences";
    Lib_print.print_List print_xml_name ppf x_l; Format.fprintf ppf "%,@]"

and print_content_spec_mod ppf = function
  | Xml_ast.None_mod -> Format.fprintf ppf "%s" "None_mod"
  | Xml_ast.Opt_mod -> Format.fprintf ppf "%s" "Opt_mod"
  | Xml_ast.Star_mod -> Format.fprintf ppf "%s" "Star_mod"
  | Xml_ast.Plus_mod -> Format.fprintf ppf "%s" "Plus_mod"

and print_ext_subset ppf = function
  | (t_o, e) ->
    Format.fprintf ppf "%,@[<1>(@,";
    Lib_print.print_Option print_text_decl ppf t_o;
    Format.fprintf ppf "%,,@ "; print_ext_subset_decl ppf e;
    Format.fprintf ppf "%,@,)@]"

and print_ext_subset_decl ppf = function
  | e_l -> Lib_print.print_List print_ext_subset_decl_elem ppf e_l

and print_ext_subset_decl_elem ppf = function
  | Xml_ast.Ext_markup_decl m ->
    Format.fprintf ppf "@[<1>%s@ " "Ext_markup_decl";
    print_markup_decl ppf m; Format.fprintf ppf "%,@]"
  | Xml_ast.Ext_conditional_sect c ->
    Format.fprintf ppf "@[<1>%s@ " "Ext_conditional_sect";
    print_conditional_sect ppf c; Format.fprintf ppf "%,@]"
  | Xml_ast.Ext_sep_decl s ->
    Format.fprintf ppf "@[<1>%s@ " "Ext_sep_decl"; print_sep_decl ppf s;
    Format.fprintf ppf "%,@]"

and print_text_decl ppf = function
  | { Xml_ast.text_version_info = v_o; Xml_ast.text_encoding_decl = e; } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>text_version_info =@ ";
    Lib_print.print_Option print_version_number ppf v_o;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>text_encoding_decl =@ ";
    print_encoding_name ppf e; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"

and print_conditional_sect ppf = function
  | Xml_ast.Include_sect e ->
    Format.fprintf ppf "@[<1>%s@ " "Include_sect";
    print_ext_subset_decl ppf e; Format.fprintf ppf "%,@]"
  | Xml_ast.Ignore_sect i ->
    Format.fprintf ppf "@[<1>%s@ " "Ignore_sect"; print_ignore_text ppf i;
    Format.fprintf ppf "%,@]"

and print_ignore_text ppf = function
  | s -> Lib_print.print_quoted_string ppf s
;;

(* End of ocamlprintc-3.3+dev4 generated code *)
