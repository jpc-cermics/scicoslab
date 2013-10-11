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

(** The specific format strings and formatters for Nsp translation. *)

module Specific_transl : Code_to_host_spec.HOST_SPECIFIC_TRANSL = struct

  type host_code = string;;

  let target_string s =

    let lim = String.length s - 1 in
    let accu = Buffer.create (lim + 2) in

    let rec loop i =
      if i <= lim then
        begin
          (match s.[i] with
           | '\"' -> Buffer.add_string accu "\"\""
           | '\'' -> Buffer.add_string accu "\'\'"
           | '\n' -> Buffer.add_string accu "\\n"
           | c -> Buffer.add_char accu c
          );
          loop (i + 1);
        end in

    Buffer.add_char accu '\"';
    loop 0;
    Buffer.add_char accu '\"';
    Buffer.contents accu
  ;;

  let print_binding_format =
    format_of_string "params.concatd[{\"%s\", %a}]"
  ;;

  let print_mask_binding print_target_value ppf
      (Instructions.Si id, { Instructions.param_prompt = prompt; param_value = v; }) =
    Format.fprintf ppf "params.concatd[{\"%s\", %a, %a}]"
      id print_target_value v
      print_target_value (Instructions.Ss prompt)
  ;;

  let evaluate_model_format =
    format_of_string "@ %a = evaluate_model (%a);@ "
  ;;

  let set_block_mask_format =
    format_of_string "params = cell (0, 3);@     @[<v>%a@]@ "
  ;;

  let set_block_parameters_format =
    format_of_string "params = cell (0, 2);@     @[<v>%a@]@ "
  ;;

  let set_diagram_context_format =
    format_of_string
      "@[<v 2>\
       %a = [...@ \
         %a]\
       @]\
       ;@ "
  ;;

  let host_prelude =
    "exec('NSP/toolboxes/scicos-4.4/loader.sce');"
  ;;

end
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
