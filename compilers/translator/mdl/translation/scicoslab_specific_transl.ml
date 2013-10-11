(***********************************************************************)
(*                                                                     *)
(*                           Simport                                   *)
(*                                                                     *)
(*          Pierre Weis, INRIA Rocquencourt                            *)
(*                                                                     *)
(*  Copyright 2010-2013,                                               *)
(*  Institut National de Recherche en Informatique et en Automatique.  *)
(*  All rights reserved.                                               *)
(*                                                                     *)
(*  This file is distributed under the terms of the BSD License.       *)
(*                                                                     *)
(***********************************************************************)

(* $Id: nsp_specific_transl.ml 6126 2013-10-08 15:49:56Z cfranchi $ *)

(** The specific format strings and formatters for Scicoslab translation. *)

module Specific_transl : Code_to_host_spec.HOST_SPECIFIC_TRANSL = struct

  type host_code = string;;

  let target_string = Nsp_specific_transl.Specific_transl.target_string;;

  let print_binding_format =
    format_of_string "params.%s = %a"
  ;;

  let print_mask_binding print_target_value ppf
      (Instructions.Si id,
      { Instructions.param_prompt = prompt; param_value = v; }) =
    Format.fprintf ppf "params.%s.value = %a;@ "
      id print_target_value v;
    Format.fprintf ppf "params.%s.prompt = %a"
      id print_target_value (Instructions.Ss prompt)
  ;;

  let evaluate_model_format =
    format_of_string "@ %a = evaluate_model (%a, %%scicos_context);@ "
  ;;

  let set_block_mask_format =
    format_of_string "params = struct ();@     @[<v>%a@]@ "
  ;;

  let set_block_parameters_format =
    format_of_string "params = struct ();@     @[<v>%a@]@ "
  ;;

  let set_diagram_context_format =
    format_of_string
      "@[<v 2>\
       %a = ...@ \
         @[<v 1>\
         [%a]\
         @]\
       @]\
       ;@ "
  ;;

  let host_prelude = "";;

end
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
