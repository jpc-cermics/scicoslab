open Machine;;
open Deep_ast;;
open Deep_ast_print;;
(* Camlpp generated file *)

open Lib_pp;;
open Format;;

open Deep_ast;;

(* For unop and binop *)
let rec print_instruction = function
  | Quote f ->
     printf "@[<1>(%s@ " "Quote"; print_quoted_float f; printf ")@]"
  | Push -> printf "Push" | Pop -> printf "Pop" | Accu -> printf "Accu"
  | Get_param i ->
     printf "@[<1>(%s@ " "Get_param"; print_quoted_int i; printf ")@]"
  | Get_global i ->
     printf "@[<1>(%s@ " "Get_global"; print_quoted_int i; printf ")@]"
  | Unary u -> printf "@[<1>(%s@ " "Unary"; print_unop u; printf ")@]"
  | Binary b -> printf "@[<1>(%s@ " "Binary"; print_binop b; printf ")@]"
  | Ternary t -> printf "@[<1>(%s@ " "Ternary"; print_ternop t; printf ")@]"
  | Quaternary q ->
     printf "@[<1>(%s@ " "Quaternary"; print_quaternop q; printf ")@]";;

let rec print_code = (function l_i -> print_list (print_instruction) l_i);;

(* End of Camlpp generated code *)
