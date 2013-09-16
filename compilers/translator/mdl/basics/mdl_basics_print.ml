(* Beginning of ocamlprintc-3.3+dev4 generated code *)

let print_natural ppf = function | i -> Lib_print.print_quoted_int ppf i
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
