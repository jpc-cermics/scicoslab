(* Beginning of ocamlprintc-3.3+dev4 generated code *)

open Ident_print;;

let print_natural ppf = function | i -> Lib_print.print_quoted_int ppf i
;;

let print_file_name ppf = function | s -> Lib_print.print_quoted_string ppf s

and print_dir_name ppf = function | s -> Lib_print.print_quoted_string ppf s

and print_explicit_file_name ppf = function
  | s -> Lib_print.print_quoted_string ppf s

and print_suffix ppf = function | s -> Lib_print.print_quoted_string ppf s
;;

let rec print_ident_binding pp_a ppf = function
  | { Mdl_basics.bound_ident = i; Mdl_basics.bound_value = a; } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>bound_ident =@ "; print_ident ppf i;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>bound_value =@ "; pp_a ppf a;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@,}@]"

and print_ident_bindings pp_a ppf = function
  | a_i_l -> Lib_print.print_List (print_ident_binding pp_a) ppf a_i_l

and print_ident_binding_table pp_a ppf = function
  | i_a_i_h_t ->
    Hash_table_print.print_t print_ident (print_ident_binding pp_a) ppf
     i_a_i_h_t
;;

let rec print_font ppf = function
  | {
      Mdl_basics.font_name = f;
      Mdl_basics.font_angle = s;
      Mdl_basics.font_size = n;
      Mdl_basics.font_weight = s0;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>font_name =@ "; print_font_name ppf f;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@[<1>font_angle =@ ";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>font_size =@ "; print_natural ppf n;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>font_weight =@ ";
    Lib_print.print_quoted_string ppf s0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"

and print_font_name ppf = function | s -> Lib_print.print_quoted_string ppf s
;;

(* End of ocamlprintc-3.3+dev4 generated code *)
