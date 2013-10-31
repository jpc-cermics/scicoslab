(* Beginning of ocamlprintc-3.3+dev4 generated code *)

let print_start_document ppf = function
  | Xml_lexer_types.Start_prolog -> Format.fprintf ppf "%s" "Start_prolog"
  | Xml_lexer_types.Start_element -> Format.fprintf ppf "%s" "Start_element"
;;

(* End of ocamlprintc-3.3+dev4 generated code *)
