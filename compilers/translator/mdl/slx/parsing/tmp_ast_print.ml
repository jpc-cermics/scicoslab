(* Beginning of ocamlprintc-3.3+dev4 generated code *)

let print_token ppf = function
  | Tmp_ast.EOF -> Format.fprintf ppf "%s" "EOF"
  | Tmp_ast.SLASH -> Format.fprintf ppf "%s" "SLASH"
  | Tmp_ast.EQUAL -> Format.fprintf ppf "%s" "EQUAL"
  | Tmp_ast.OPENING -> Format.fprintf ppf "%s" "OPENING"
  | Tmp_ast.CLOSING -> Format.fprintf ppf "%s" "CLOSING"
  | Tmp_ast.AUTOCLOSING -> Format.fprintf ppf "%s" "AUTOCLOSING"
  | Tmp_ast.QUOTE -> Format.fprintf ppf "%s" "QUOTE"
  | Tmp_ast.IDENT s ->
    Format.fprintf ppf "@[<1>%s@ " "IDENT";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Tmp_ast.ATTRIBUTE s ->
    Format.fprintf ppf "@[<1>%s@ " "ATTRIBUTE";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Tmp_ast.TEXT s ->
    Format.fprintf ppf "@[<1>%s@ " "TEXT";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
;;

(* End of ocamlprintc-3.3+dev4 generated code *)
