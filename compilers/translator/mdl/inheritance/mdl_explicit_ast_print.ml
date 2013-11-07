(* Beginning of ocamlprintc-3.3+dev4 generated code *)

open Mdl_interface_explicit_ast_print;;

open Mdl_implementation_explicit_ast_print;;

let print_explicit_simulink_file ppf = function
  | Mdl_explicit_ast.Explicit_model e ->
    Format.fprintf ppf "@[<1>%s@ " "Explicit_model";
    print_explicit_model ppf e; Format.fprintf ppf "%,@]"
  | Mdl_explicit_ast.Explicit_library e ->
    Format.fprintf ppf "@[<1>%s@ " "Explicit_library";
    print_explicit_model ppf e; Format.fprintf ppf "%,@]"
  | Mdl_explicit_ast.Explicit_interface e ->
    Format.fprintf ppf "@[<1>%s@ " "Explicit_interface";
    print_explicit_interface ppf e; Format.fprintf ppf "%,@]"
;;

(* End of ocamlprintc-3.3+dev4 generated code *)
