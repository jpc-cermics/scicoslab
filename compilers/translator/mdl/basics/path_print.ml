(* Beginning of ocamlprintc-3.3+dev4 generated code *)

let print_file_name ppf = function | s -> Lib_print.print_quoted_string ppf s

and print_dir_name ppf = function | s -> Lib_print.print_quoted_string ppf s

and print_explicit_file_name ppf = function
  | e ->
    (fun s -> Lib_print.print_quoted_string ppf s)
     (Path.of_explicit_file_name e)

and print_file_suffix ppf = function
  | Path.Suffix s ->
    Format.fprintf ppf "@[<1>%s@ " "Suffix";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
;;

let print_t ppf = function
  | d_l -> Lib_print.print_List print_dir_name ppf d_l
;;

(* End of ocamlprintc-3.3+dev4 generated code *)
