(* Beginning of ocamlprintc-3.3+dev4 generated code *)

let print_intercal pp_a pp_b ppf = function
  | (a_o, t_b_a_o_l) ->
    Format.fprintf ppf "%,@[<1>(@,"; Lib_print.print_Option pp_a ppf a_o;
    Format.fprintf ppf "%,,@ ";
    Lib_print.print_List
     ((fun ppf (b, a_o0) ->
       Format.fprintf ppf "%,@[<1>(@,"; pp_b ppf b;
       Format.fprintf ppf "%,,@ "; Lib_print.print_Option pp_a ppf a_o0;
       Format.fprintf ppf "%,@,)@]")
     ) ppf t_b_a_o_l;
    Format.fprintf ppf "%,@,)@]"
;;

let print_t pp_a pp_b ppf = function
  | a_b_i -> print_intercal pp_a pp_b ppf a_b_i
;;

(* End of ocamlprintc-3.3+dev4 generated code *)
