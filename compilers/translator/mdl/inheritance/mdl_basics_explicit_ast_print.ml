(* Beginning of ocamlprintc-3.3+dev4 generated code *)

open Mdl_basics_print;;

open Mdl_block_types_print;;

open Mdl_ast_print;;

open Mdl_deep_ast_print;;

let print_explicit_value ppf = function | d -> print_deep_value ppf d

and print_explicit_color ppf = function | d -> print_deep_color ppf d

and print_explicit_rotation ppf = function | n -> print_natural ppf n

and print_explicit_mirror ppf = function | b -> Lib_print.print_bool ppf b

and print_explicit_position ppf = function | d -> print_deep_position ppf d

and print_explicit_state ppf = function | d -> print_deep_state ppf d

and print_explicit_tag ppf = function | d -> print_deep_tag ppf d

and print_explicit_zorder ppf = function | d -> print_deep_zorder ppf d

and print_explicit_port ppf = function | d -> print_deep_port ppf d

and print_explicit_ports ppf = function | d -> print_deep_ports ppf d

and print_explicit_ports_description ppf = function
  | d -> print_deep_ports_description ppf d

and print_explicit_placement ppf = function | d -> print_deep_placement ppf d

and print_explicit_drop_shadow ppf = function
  | b -> Lib_print.print_bool ppf b

and print_explicit_show_name ppf = function | b -> Lib_print.print_bool ppf b

and print_explicit_treat_as_atomic_unit ppf = function
  | b_o -> Lib_print.print_Option Lib_print.print_bool ppf b_o

and print_explicit_sid ppf = function | d -> print_deep_sid ppf d
;;

let print_explicit_font ppf = function
  | {
      Mdl_basics_explicit_ast.explicit_font_name = f;
      Mdl_basics_explicit_ast.explicit_font_angle = f0;
      Mdl_basics_explicit_ast.explicit_font_size = n;
      Mdl_basics_explicit_ast.explicit_font_weight = f1;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>explicit_font_name =@ ";
    print_font_name ppf f; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_font_angle =@ ";
    print_font_angle ppf f0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_font_size =@ "; print_natural ppf n;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_font_weight =@ ";
    print_font_weight ppf f1; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"
;;

let print_explicit_block_type ppf = function
  | Mdl_basics_explicit_ast.Explicit_block_type b ->
    Format.fprintf ppf "@[<1>%s@ " "Explicit_block_type";
    print_block_type ppf b; Format.fprintf ppf "%,@]"
  | Mdl_basics_explicit_ast.Explicit_block_source_type b ->
    Format.fprintf ppf "@[<1>%s@ " "Explicit_block_source_type";
    print_block_source_type ppf b; Format.fprintf ppf "%,@]"
;;

(* End of ocamlprintc-3.3+dev4 generated code *)
