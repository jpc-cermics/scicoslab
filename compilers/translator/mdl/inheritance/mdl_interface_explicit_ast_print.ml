(* Beginning of ocamlprintc-3.3+dev4 generated code *)

open Ident_print;;

open Mdl_ast_print;;

open Mdl_deep_ast_print;;

open Mdl_basics_explicit_ast_print;;

open Mdl_configuration_print;;

let print_explicit_block_interface_kind ppf = function
  | Mdl_interface_explicit_ast.Ebik_primitive ->
    Format.fprintf ppf "%s" "Ebik_primitive"
  | Mdl_interface_explicit_ast.Ebik_subsystem ->
    Format.fprintf ppf "%s" "Ebik_subsystem"
  | Mdl_interface_explicit_ast.Ebik_s_function ->
    Format.fprintf ppf "%s" "Ebik_s_function"
;;

let print_explicit_block_interface_parameters_table ppf = function
  | i_d_h_t ->
    Hash_table_print.print_t print_ident
     print_deep_block_interface_parameter_type ppf i_d_h_t
;;

let print_explicit_block_interface ppf = function
  | {
      Mdl_interface_explicit_ast.ebi_source_block = b_o;
      Mdl_interface_explicit_ast.ebi_ports_description = e;
      Mdl_interface_explicit_ast.ebi_kind = e0;
      Mdl_interface_explicit_ast.ebi_parameters = e1;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>ebi_source_block =@ ";
    Lib_print.print_Option print_block_source_block ppf b_o;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>ebi_ports_description =@ ";
    print_explicit_ports_description ppf e; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>ebi_kind =@ ";
    print_explicit_block_interface_kind ppf e0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>ebi_parameters =@ ";
    print_explicit_block_interface_parameters_table ppf e1;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@,}@]"
;;

let print_explicit_block_interface_table ppf = function
  | e_e_h_t ->
    Hash_table_print.print_t print_explicit_block_type
     print_explicit_block_interface ppf e_e_h_t
;;

let print_interface_name ppf = function
  | s -> Lib_print.print_quoted_string ppf s
;;

let print_explicit_interface ppf = function
  | {
      Mdl_interface_explicit_ast.ei_name = i;
      Mdl_interface_explicit_ast.ei_table = e;
      Mdl_interface_explicit_ast.ei_version = i0;
      Mdl_interface_explicit_ast.ei_source = f;
    } ->
    Format.fprintf ppf "%,@[<1>{@,"; Format.fprintf ppf "%,@[<1>ei_name =@ ";
    print_interface_name ppf i; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>ei_table =@ ";
    print_explicit_block_interface_table ppf e; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>ei_version =@ ";
    print_interface_version ppf i0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>ei_source =@ "; print_file_name ppf f;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@,}@]"
;;

let print_explicit_interfaces ppf = function
  | e_l -> Lib_print.print_List print_explicit_interface ppf e_l
;;

(* End of ocamlprintc-3.3+dev4 generated code *)
