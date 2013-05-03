(* Beginning of ocamlprintc generated code *)

(* $Id$ *)


let print_file_name = (fun ppf s -> Lib_print.print_quoted_string ppf s)

and print_dir_name = (fun ppf s -> Lib_print.print_quoted_string ppf s)

and print_explicit_file_name =
  (fun ppf s -> Lib_print.print_quoted_string ppf s)
;;

(** The name of a file, the name of a directory, and the explicit name of a
    file. *)

let print_t =
  (fun ppf d_l -> Lib_print.print_List print_dir_name ppf d_l)
;;

(** A directory path is a list of directory names. *)

(* End of /usr/local/bin/ocamlprintc generated code *)

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
