(* Beginning of ocamlprintc-3.3+dev4 generated code *)

let print_text ppf = function | s -> Lib_print.print_quoted_string ppf s
;;

let print_char_data_text ppf = function | t -> print_text ppf t
;;

let print_nm_token ppf = function | s -> Lib_print.print_quoted_string ppf s
;;

let print_xml_name ppf = function
  | x -> (fun n -> print_nm_token ppf n) (Xml_basics_ast.of_xml_name x)
;;

let print_pi_target ppf = function
  | p -> (fun x -> print_xml_name ppf x) (Xml_basics_ast.of_pi_target p)
;;

let print_tag_name ppf = function | x -> print_xml_name ppf x
;;

let print_tag_attribute_name ppf = function | x -> print_xml_name ppf x
;;

let print_entity_name ppf = function | x -> print_xml_name ppf x
;;

let print_notation_name ppf = function | x -> print_xml_name ppf x
;;

let print_att_value_text ppf = function | t -> print_text ppf t
;;

let print_reference ppf = function
  | Xml_basics_ast.Char_ref i ->
    Format.fprintf ppf "@[<1>%s@ " "Char_ref";
    Lib_print.print_quoted_int32 ppf i; Format.fprintf ppf "%,@]"
  | Xml_basics_ast.Entity_ref e ->
    Format.fprintf ppf "@[<1>%s@ " "Entity_ref"; print_entity_name ppf e;
    Format.fprintf ppf "%,@]"
;;

let rec print_att_value ppf = function
  | a_l -> Lib_print.print_List print_att_value_elem ppf a_l

and print_att_value_elem ppf = function
  | Xml_basics_ast.Att_value_text a ->
    Format.fprintf ppf "@[<1>%s@ " "Att_value_text";
    print_att_value_text ppf a; Format.fprintf ppf "%,@]"
  | Xml_basics_ast.Att_value_reference r ->
    Format.fprintf ppf "@[<1>%s@ " "Att_value_reference";
    print_reference ppf r; Format.fprintf ppf "%,@]"
;;

(* End of ocamlprintc-3.3+dev4 generated code *)
