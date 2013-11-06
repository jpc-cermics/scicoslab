(* Beginning of ocamlprintc-3.3+dev4 generated code *)

let print_start_document ppf = function
  | Xml_lexer_types.Start_prolog -> Format.fprintf ppf "%s" "Start_prolog"
  | Xml_lexer_types.Start_element -> Format.fprintf ppf "%s" "Start_element"
;;

let print_att ppf = function
  | (x_t, x_a) ->
    Format.fprintf ppf "%,@[<1>(@,";
    Xml_basics_ast_print.print_tag_attribute_name ppf x_t;
    Format.fprintf ppf "%,,@ "; Xml_basics_ast_print.print_att_value ppf x_a;
    Format.fprintf ppf "%,@,)@]"
;;

let rec print_token_tag ppf = function
  | (x_t, a) ->
    Format.fprintf ppf "%,@[<1>(@,";
    Xml_basics_ast_print.print_tag_name ppf x_t; Format.fprintf ppf "%,,@ ";
    print_attributes ppf a; Format.fprintf ppf "%,@,)@]"

and print_attributes ppf = function
  | a_l -> Lib_print.print_List print_att ppf a_l
;;

let print_char_data_intercal ppf = function
  | x_c_x_r_i_t ->
    Intercal_print.print_t Xml_basics_ast_print.print_char_data_text
     Xml_basics_ast_print.print_reference ppf x_c_x_r_i_t
;;

(* End of ocamlprintc-3.3+dev4 generated code *)
