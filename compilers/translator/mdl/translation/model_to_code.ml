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

(* $Id$ *)

(** From spit form tree to symbolic code for Scicos API. *)
open Mdl_ast;;
open Mdl_deep_ast;;
open Mdl_implementation_explicit_ast;;
open Mdl_translation;;
open Instructions;;
open Genr_utils;;
open Genr_block;;
open Concat_list;;

let mask_initialisation = "MaskInitialization";;

let string_of_scicos_block_ident (Sbi s) = s;;

let find_deep_binding id bds =
  List.find (fun bd -> bd.Binding.bound_ident = id) bds
;;

let find_deep_value id bds =
  (find_deep_binding id bds).Binding.bound_value
;;

let scicos_point location { deep_x = x; deep_y = y; } =
  {
    sp_x = float_of_int x;
    sp_y = float_of_int (location.ymax - location.ymin - y);
  }
;;

let scicos_origin location { xpos = x; ypos = y; } =
  scicos_point location { deep_x = x; deep_y = y; }
;;

let scicos_line_point dpoint =
  {
    sp_x = float_of_int dpoint.deep_x;
    sp_y = float_of_int (- dpoint.deep_y);
  }
;;

let scicos_line_points = List.map scicos_line_point;;

let scicos_location location =
  let xmax = float_of_int location.xmax
  and ymax = float_of_int location.ymax
  and xmin = float_of_int location.xmin
  and ymin = float_of_int location.ymin in
  {
    sl_xmin = xmin;
    sl_xmax = xmax;
    sl_ymin = ymin;
    sl_ymax = ymax;
  }
;;

let make_genr_info explicit_block_type known explicit_block_bindings =
  let ports_desc =
    explicit_block_bindings.
      explicit_block_graphical.explicit_block_ports_description in
  let explicit_block_name =
    explicit_block_bindings.
      explicit_block_graphical.explicit_block_name in
  let block_parameters = explicit_block_bindings.explicit_block_parameters
  and block_bindings =
    explicit_block_bindings.explicit_block_specific_binding_table in
  let ebp_table =
    if known then block_parameters else block_bindings in
  {
    Genr_block.block_arguments = ebp_table;
    block_bindings = block_bindings;
    block_ports_description = ports_desc;
    block_explicit_type = explicit_block_type;
    block_explicit_name = explicit_block_name;
  }
;;

let warn_port port_name dir src_block_name dst_block_name =
  Say.warning (
    Printf.sprintf
      "In a line from %S to %S:\n  \
       using port %s as %s"
      src_block_name dst_block_name port_name dir
    );
;;

let check_port_value src_block_name dst_block_name dir port_value =
  let warn port_name =
    warn_port port_name dir src_block_name dst_block_name in
  match port_value with
  | Port_number _ -> ()
  | Port_enable -> warn "enable"
  | Port_trigger -> warn "trigger"
  | Port_state -> warn "state"
  | Port_ident id -> warn ("ident " ^ id)
;;

let compile_lines tbl scsm_id explicit_lines =

  let rec loop accu = function
    | [] -> List.rev accu
    | (  Explicit_line_connection line_body
       | Explicit_line_directed line_body) :: lines ->
      begin match line_body with
      | {
          explicit_line_destination = None;
          _
        } ->
        assert false

      | {
          explicit_line_font = _;
          explicit_line_source = ({
            connector_block = src_block_name;
            connector_port = src_port_value;
          } as connector_src);
          explicit_line_destination = Some ({
            connector_block = dst_block_name;
            connector_port = dst_port_value;
          }  as connector_dst);
          explicit_line_branches = _;
          explicit_line_name = _;
          explicit_line_labels = _;
          explicit_line_points = line_points;
        } ->

        let check_port =
          check_port_value src_block_name dst_block_name in

        check_port "source" src_port_value;
        check_port "destination" dst_port_value;

        let points =
          match line_points with
          | None -> []
          | Some points -> points in

        let src_block_tag =
          get_block_tag tbl src_block_name
        and dst_block_tag =
          get_block_tag tbl dst_block_name in

        loop
          (Add_explicit_link (
             scsm_id,
             (Cs (src_block_tag, connector_src)),
             (Cd (dst_block_tag, connector_dst)),
             scicos_line_points points) :: accu)
          lines
      end in

  list (loop [] explicit_lines)
;;

let compile_annotations
    table scsm_id block_id system_location explicit_annotations =

  let rec loop accu = function
    | [] -> accu
    | {
         explicit_annotation_name = annotation_name;
         explicit_annotation_position = deep_annotation_position;
         explicit_annotation_font = explicit_font;
         explicit_annotation_graphical = _explicit_font_and_colors;
         explicit_annotation_graphical_defaults = _explicit_annotation_graphical_defaults;
      } :: annotations ->
      assert (String.length annotation_name <> 0);
    let parameters =
      (Genr_utils.host_ident "txt",
       Ss (Mdl_translation.host_string_of_deep_value
             (Deep_string annotation_name))),
      [
       (host_ident "font",
        Ss (host_string_of_deep_value (scicos_font_value explicit_font)));
       (host_ident "siz",
        Ss (host_string_of_deep_value (scicos_font_size explicit_font)));
      ] in

    let add_block_instruct = add_dummy_block table scsm_id block_id in
    let block_body =

      let orig = scicos_origin system_location deep_annotation_position in
      [
        Instantiate_block (block_id, scicos_annotation_type);
        Set_block_origin (block_id, orig);
  (*
          Set_block_size (block_id, );
          Set_block_theta (block_id, );
  *)
        Set_block_parameters (block_id, parameters);
        add_block_instruct;
      ] in

    loop (concat accu (list block_body)) annotations in

  loop (list []) explicit_annotations
;;

let compile_graphics height ebg block_id genr_info =

  let evtnin = 0
  and evtnout = 0 in

  let bg, fg =
    scicos_color (ebg.explicit_block_background_color),
    scicos_color (ebg.explicit_block_foreground_color) in

  let scicos_geometry theta {
    xmin = xmin; ymin = ymin;
    xmax = xmax; ymax = ymax;
  } =
    let xmin = float xmin and ymin = float ymin
    and xmax = float xmax and ymax = float ymax in
    let w = xmax -. xmin in
    let h = ymax -. ymin in

    if (theta mod 180) <> 0 then
      let size = {
        ss_w = h;
        ss_h = w;
      } in
      let origin = {
        sp_x = xmin +. size.ss_h /. 2. -. size.ss_w /. 2.;
        sp_y = height -. ymin -. size.ss_h /. 2. -. size.ss_w /. 2.;
      } in
      (origin, size)
    else
      let size = {
          ss_w = w;
          ss_h = h;
      } in
      let origin = {
        sp_x = xmin;
        sp_y = height -. ymin -. size.ss_h;
      } in
     (origin, size) in

  let block_mirror = ebg.explicit_block_mirror
  and block_name = ebg.explicit_block_name
  and theta = ebg.explicit_block_rotation in

  let add_show_name_instruction code =
    if ebg.explicit_block_show_name
    then Set_block_ident (block_id, block_name) :: code
    else code in

  let origin, size =
    scicos_geometry theta ebg.explicit_block_position in

  let ports_desc = genr_info.block_ports_description in

  if genr_info.block_explicit_type = Mdl_split.split_block_type
  then

    let origin = {
        sp_x = -1.0;
        sp_y = -1.0;
    } in
    Set_block_nin (block_id, ports_desc.port_nin) ::
    Set_block_nout (block_id, ports_desc.port_nout) ::
    [ Set_block_origin (block_id, origin); ]

  else

    Set_block_bg_color (block_id, bg) ::
    Set_block_fg_color (block_id, fg) ::
    Set_block_nin (block_id, ports_desc.port_nin) ::
    Set_block_nout (block_id, ports_desc.port_nout) ::
    Set_block_evtnin (block_id, evtnin) ::
    Set_block_evtnout (block_id, evtnout) ::
    Set_block_flip (block_id, block_mirror) ::
    add_show_name_instruction [
      Set_block_origin (block_id, origin);
      Set_block_size (block_id, size);
      Set_block_theta (block_id, float_of_int theta);
    ]
;;

let make_sub_system_function_ident index =
  let fun_name = Printf.sprintf "subsystem_%d" index in
  index + 1,
  Genr_utils.host_function_ident fun_name
;;

let get_mask_params mask_items =

  let rec loop accu = function
    | [] -> List.rev accu
    | (var, var_num, prompt, v) :: mis ->
      loop
        ((
           Si var, var_num, { param_prompt = prompt; param_value = v; }
         ) :: accu)
        mis in
  loop [] mask_items
;;

let find_mask_prompts mask_prompt_string =
  let ib = Scanf.Scanning.from_string mask_prompt_string in
  let rec loop accu =
    if Scanf.Scanning.end_of_input ib then List.rev accu else
    Scanf.bscanf ib "%s@|"
      (fun mask_prompt -> loop (mask_prompt :: accu)) in
  try
    loop []
  with
  | Scanf.Scan_failure s
  | Failure s ->
    Say.fatal_error
      (Printf.sprintf
         "Mdl_to_scicos.find_mask_prompts: \
          while scanning %S, encountered error %s"
         mask_prompt_string
         s)
;;

let list_mapi f init =
  let rec loop accu i = function
    | [] -> List.rev accu
    | x :: l -> loop (f i x :: accu) (i + 1) l in
  loop [] init
;;

let make_mask_variable var_num prompt =
  let var = Printf.sprintf "%s%d" "m_a_s_k_" var_num in
  (var, var_num, prompt)
;;

let make_mask_variables prompts = list_mapi make_mask_variable 1 prompts;;

let get_mask_variables mask_variables mask_prompts =

  let ib = Scanf.Scanning.from_string mask_variables in

  let rec loop i accu = function
    | [] -> List.rev accu
    | mask_prompt :: mask_prompts ->
      if Scanf.Scanning.end_of_input ib then
        let mask_variable = make_mask_variable i mask_prompt in
        loop (succ i) (mask_variable :: accu) mask_prompts
      else
        Scanf.bscanf ib "%s@=%c%d;"
          (fun var var_code var_num ->
           match var_code with
           | '&' | '@' ->
             let mask_variable =
               if var_num = i
               then var, var_num, mask_prompt
               else make_mask_variable i mask_prompt in
             loop (succ i) (mask_variable :: accu) mask_prompts
           | c ->
             Say.fatal_error
               (Printf.sprintf
                  "Mdl_to_scicos.get_mask_variables: \
                   while scanning %S, encountered %C char separator"
                  mask_variables
                  c)) in

  try
    loop 1 [] mask_prompts
  with
  | Scanf.Scan_failure s
  | Failure s ->
    Say.fatal_error
      (Printf.sprintf
         "Mdl_to_scicos.get_mask_variables: while scanning %S, encountered %s"
         mask_variables
         s)
;;

let get_mask_items mask_value_string mask_vars =

  let ib = Scanf.Scanning.from_string mask_value_string in

  let rec loop accu = function
    | [] -> List.rev accu
    | (var, var_num, prompt) :: mask_vars ->
      if Scanf.Scanning.end_of_input ib then
        Say.fatal_error
          "Mdl_to_scicos.get_mask_items: \
           not enough values for mask parameters" else
      Scanf.bscanf ib "|%[^|]"
        (fun v ->
         let mask_item = var, var_num, prompt, Ss v in
         loop (mask_item :: accu) mask_vars) in

  try
    match mask_vars with
    | [] ->
      if String.length mask_value_string = 0 then [] else
      Say.fatal_error
        "Mdl_to_scicos.get_mask_items: \
         too many values for mask parameters"
    | (var, var_num, prompt) :: mask_vars ->
      Scanf.bscanf ib "%[^|]"
        (fun v ->
         let mask_item = var, var_num, prompt, Ss v in
         loop [ mask_item ] mask_vars)
  with
  | Scanf.Scan_failure s
  | Failure s ->
    Say.fatal_error
      (Printf.sprintf
         "Mdl_to_scicos.get_mask_items: \
          while scanning %S, encountered %s"
         mask_value_string
         s)
;;

let get_mask_and_context is_field get_field =
  let get_string_field field =
    host_string_of_deep_value (get_field field).Binding.bound_value in

  let get_with_fatal_error field err_msg =
    if is_field field then get_string_field field else
    Say.fatal_error err_msg in

  let get_with_default field warn_msg default =
    if is_field field
    then
      get_string_field field
    else begin
      Say.warning warn_msg;
      default
    end in

  let mask_prompt_string =
    get_with_fatal_error
      "MaskPromptString" "no prompt string in mask" in

  let mask_prompts = find_mask_prompts mask_prompt_string in

  let mask_variables =
    if is_field "MaskVariables"
    then get_mask_variables (get_string_field "MaskVariables") mask_prompts
    else make_mask_variables mask_prompts in

  let mask_items =
    let mask_value_string =
      get_with_fatal_error
        "MaskValueString" "no values for parameters in mask" in
    get_mask_items mask_value_string mask_variables in

  let params = get_mask_params mask_items in

  let mask_description =
    get_with_default
      "MaskDescription" "No description in mask" "?" in

  let substitute_arobas mask_variables script =

    let mask_variables =
      Array.of_list
        (List.sort (fun (_, i, _) (_, j, _) -> Pervasives.compare i j)
           mask_variables) in

    let get_mask_variable i =
      let var, _, _ = mask_variables.(i) in
      var in

    let ib = Scanf.Scanning.from_string script in
    let b = Buffer.create (6 * String.length script) in

    let rec loop () =
      if Scanf.Scanning.end_of_input ib then Buffer.contents b else
      Scanf.bscanf ib "%c"
        (function
         | ('&' | '@') as c ->
           if Scanf.Scanning.end_of_input ib then go_on c else
           Scanf.bscanf ib "%0c"
             (function
              | '1' .. '9' ->
                Scanf.bscanf ib "%d"
                  (function i ->
                   Buffer.add_string b (get_mask_variable (i - 1)); loop ())
              | _ -> go_on c)
         | c -> go_on c)

    and go_on c = Buffer.add_char b c; loop () in

    try
      loop ()
    with
    | Scanf.Scan_failure s
    | Failure s ->
      Say.fatal_error
        (Printf.sprintf
           "Mdl_to_scicos.get_mask_and_context: \
            while scanning %S, encountered error %s"
           script
           s) in

  let get_script mask_initialisation =
    let script = get_string_field mask_initialisation in
    substitute_arobas mask_variables script in

  let script =
    if is_field mask_initialisation
    then Some (get_script mask_initialisation)
    else
      (Say.debug (Printf.sprintf
         "%s was not found: considered as an empty script"
         mask_initialisation);
       None) in

  {
    mask_description = mask_description;
    mask_params =
      List.map
        (fun (var, _, mask_value) -> (var, mask_value))
        params;
  },
  script
;;

let translate_block table translator block_id genr_info =
  Mdl_translation.reset_genr_table table;
  Say.debug (
    Printf.sprintf "Translating block %S" genr_info.block_explicit_name);
  translator block_id genr_info
;;

let rec compile_blocks table system_location index system_funs blocks =

  let height =
    float_of_int
      (system_location.ymax - system_location.ymin) in

  let rec loop index funs code_accu = function
    | [] -> index, funs, code_accu
    | b :: bs ->

      let block_id = Mdl_translation.get_block_ident table
      and scsm_id = Mdl_translation.get_diagram_ident table in

      let index, funs, code_block =

        match b with
        | Explicit_block_regular ({
            explicit_block_reg_name = block_name;
            explicit_block_reg_sid = _explicit_sid_opt;
            explicit_block_reg_type = explicit_block_type;
            explicit_block_reg_body = {
              explicit_block_bindings = explicit_block_bindings;
              explicit_block_array = _explicit_array_opt;
              explicit_block_system = Some sub_system;
              explicit_block_object = explicit_object_opt;
            } as _explicit_block_reg_body;
            explicit_block_reg_known = known;
            explicit_block_reg_treat_as_atomic_unit = treat_as_atomic_unit;
          } as _explicit_block_body) ->

          let genr_info =
            make_genr_info explicit_block_type known explicit_block_bindings in

          let code_graphics =
            let ebg = explicit_block_bindings.explicit_block_graphical in
            compile_graphics height ebg block_id genr_info in

          let add_treat_as_atomic_unit_instruction code =
            match treat_as_atomic_unit with
            | None -> code
            | Some taau ->
              Set_super_block_atomic_property (block_id, taau) :: code in

          let index, sub_system_function_ident, funs =
            compile_sub_system index funs sub_system in

          let temp_id = "tmp_diag" in
          let super_block_diagram_ident = Sdi temp_id in

          let add_super_block_mask code =
            match explicit_object_opt with
            | None ->
              mask_super_block
                block_id super_block_diagram_ident explicit_block_bindings
                code
            | Some explicit_object ->
              mask_super_block_object
                block_id super_block_diagram_ident explicit_object code in

          let code_system =
            cons
              (Instantiate_super_block block_id)
              (concat
                 (list (add_treat_as_atomic_unit_instruction code_graphics))
                 (list (
                    Set_function_call
                      (Si temp_id, sub_system_function_ident, []) ::
                      add_super_block_mask (
                      (Fill_super_block
                         (block_id, super_block_diagram_ident) ::
                         [ add_block table scsm_id block_id block_name; ])))
                 )
              ) in

          index,
          funs,
          code_system

(* FIXME: no reference block can have a sub system ?
   Put it another way: a Reference block should not have
   an explicit_block_system field. This would simplify this code and some
   other parts of the translator and should be enforced by the mdl_deep_ast
   type definition reflecting the distinct bodies for Reference and Regular
   blocks.
*)
        | Explicit_block_reference {
            explicit_block_ref_name = block_name;
            explicit_block_ref_sid = _explicit_sid_opt;
            explicit_block_ref_source_block = _;
            explicit_block_ref_type = _explicit_block_type;
            explicit_block_ref_body = {
              explicit_block_bindings = _explicit_block_bindings;
              explicit_block_array = _explicit_array_opt;
              explicit_block_system = Some _;
              explicit_block_object = _explicit_object_opt;
            };
            explicit_block_ref_known = _known;
          } ->
          Say.debug (Printf.sprintf
            "Block %s is a Reference and has a sub system!"
            block_name
          );
          assert false

        | Explicit_block_regular {
            explicit_block_reg_name = block_name;
            explicit_block_reg_sid = _explicit_sid_opt;
            explicit_block_reg_type = explicit_block_type;
            explicit_block_reg_body = {
              explicit_block_bindings = explicit_block_bindings;
              explicit_block_array = _explicit_array_opt;
              explicit_block_system = None;
              explicit_block_object = _explicit_object_opt;
            };
            explicit_block_reg_known = known;
            explicit_block_reg_treat_as_atomic_unit = _;
          }

        | Explicit_block_reference {
            explicit_block_ref_name = block_name;
            explicit_block_ref_sid = _explicit_sid_opt;
            explicit_block_ref_source_block = _;
            explicit_block_ref_type = explicit_block_type;
            explicit_block_ref_body = {
              explicit_block_bindings = explicit_block_bindings;
              explicit_block_array = _explicit_array_opt;
              explicit_block_system = None;
              explicit_block_object = _explicit_object_opt;
            };
            explicit_block_ref_known = known;
          } ->

          let genr_info =
            make_genr_info explicit_block_type known explicit_block_bindings in

          let code_graphics =
            let ebg = explicit_block_bindings.explicit_block_graphical in
            compile_graphics height ebg block_id genr_info in

          let translator =
            try find_translator explicit_block_type with
            | Not_found ->
              let ty =
              (*
                if known then Mdl_translation.not_yet_translated_block_type
                else
                  Say.fatal_error
                    (Printf.sprintf "block %S is unknown"
                       (Mdl_basics_to_explicit_ast.name_of_explicit_block_type
                          explicit_block_type)) *)
                Mdl_translation.not_yet_translated_block_type in

              try find_translator ty with
              | _ -> assert false in

          let block_code =
            translate_block table translator block_id genr_info in

          index,
          funs,
          concat
            block_code
            (concat
              (list code_graphics)
              (list [ add_block table scsm_id block_id block_name; ])) in

      loop index funs (concat code_accu code_block) bs in

  loop index system_funs (list []) blocks

and mask_super_block_object block_id super_scsm_id blk_object code =
  match blk_object.Mdl_deep_ast.deep_object_propname with
  | None -> code
  | Some "MaskObject" ->

    let find_deep_value_in_object_items ident =

      let rec find_value = function
      | [] -> None
      | (Deep_object_type _
        | Deep_object_name _
        | Deep_object_vendor_binding _
        | Deep_object_array _
        | Deep_object_item _) :: items -> find_value items
      | Deep_object_binding binding :: items ->
        if binding.Binding.bound_ident = ident
        then Some (binding.Binding.bound_value) else
        find_value items in

      find_value in

    let script_value_option =
      find_deep_value_in_object_items "Initialization"
        blk_object.deep_object_items in

    let mask_description_value_option =
      find_deep_value_in_object_items "Description"
        blk_object.deep_object_items in

    let mask_display_value_option =
      find_deep_value_in_object_items "Display"
         blk_object.deep_object_items in

    let find_mask_parameter_in_deep_object_items deep_object_items =
      let set_opt e x = function
        | None -> Some x
        | _ -> Say.fatal_error e in
      let set_type_opt =
        set_opt (Printf.sprintf
          "in mask parameter: %S set twice" "Type") in
      let set_name_opt =
        set_opt (Printf.sprintf
          "in mask parameter: %S set twice" "Name") in
      let set_prompt_opt =
        set_opt (Printf.sprintf
          "in mask parameter: %S set twice" "Prompt") in
      let set_value_opt =
        set_opt (Printf.sprintf
          "in mask parameter: %S set twice" "Value") in
      let rec loop type_opt name_opt prompt_opt value_opt = function
        | [] -> type_opt, name_opt, prompt_opt, value_opt
        | Deep_object_type object_type :: items ->
          loop (set_type_opt object_type type_opt) name_opt prompt_opt value_opt items
        | Deep_object_name object_name :: items ->
          loop type_opt (set_name_opt object_name name_opt) prompt_opt value_opt items
        | Deep_object_binding {
            Binding.bound_ident = "Prompt";
            bound_value = prompt_value;
          } :: items ->
          loop type_opt name_opt (set_prompt_opt prompt_value prompt_opt)
            value_opt items
        | Deep_object_binding {
            Binding.bound_ident = "Value";
            bound_value = value_value;
          } :: items ->
          loop type_opt name_opt prompt_opt (set_value_opt value_value value_opt) items
        | (
            Deep_object_binding _
          | Deep_object_vendor_binding _
          | Deep_object_array _
          | Deep_object_item _
          ) :: items ->
          loop type_opt name_opt prompt_opt value_opt items in

      let type_opt, name_opt, prompt_opt, value_opt =
        loop None None None None deep_object_items in

      match type_opt, name_opt, prompt_opt, value_opt with
      | Some typ, Some name, Some prompt, Some value ->
        let param_value_as_string =
          Mdl_basics_to_explicit_ast.string_of_deep_value
            (Printf.sprintf "a %S of a parameter was not a string" "Value")
            value in
        let param_value =
          if typ = "edit" then
            Sv param_value_as_string else
          if typ = "popup" then
            Ss param_value_as_string else
          Say.fatal_error (Printf.sprintf
            "mask parameter type %s is unknown" typ)  in

        Si name, {
          param_prompt =
            Mdl_basics_to_explicit_ast.string_of_deep_value
              (Printf.sprintf "a %S of a parameter was not a string" "Prompt")
              prompt;
          param_value = param_value;
        }
      | _, _, _, _ -> Say.fatal_error "an incomplete mask parameter was found" in

    let find_mask_in_deep_array_items items =

      let rec loop accu i =
        if i < Array.length items then
          let accu =
            match items.(i) with
            | Deep_array_name _
            | Deep_array_sub_array _
            | Deep_array_custom_property _
            | Deep_array_matstruct _
            | Deep_array_vendor_binding _
            | Deep_array_vendor_configset _
            | Deep_array_binding _  -> accu
            | Deep_array_object {
              deep_object_id = _object_id;
              deep_object_classname = _class_name_option;
              deep_object_propname = _prop_name_option;
              deep_object_items = deep_object_items;
            } ->
              find_mask_parameter_in_deep_object_items deep_object_items
              :: accu in
          loop accu (succ i) else
          match accu with
          | [] -> None
          | _ -> Some (List.rev accu) in
      loop [] 0 in

    let find_mask_params_value_in_object_items ident =

      let rec find_value = function
      | [] -> None
      | (Deep_object_type _
        | Deep_object_name _
        | Deep_object_vendor_binding _
        | Deep_object_item _
(* if deep_object_propname = Some "Parameters";
   then only one name.prompt,value triple.
    Name                    "aeromodel"
    Prompt                  "Aero Model Selection"
    Value                   "AC.Aero.use_FASER_aero"
 *)
        | Deep_object_binding _) :: items -> find_value items
      | Deep_object_array {
          deep_array_type = Array_type "Simulink.MaskParameter";
          deep_array_propname = propname;
          deep_array_bindings = deep_array_items;
        } :: _items when propname = ident ->
        find_mask_in_deep_array_items deep_array_items
      | Deep_object_array {
          deep_array_type =
            (Struct | Cell | Handle | Array_type _);
          deep_array_propname = _propname;
          deep_array_bindings = _deep_array_items;
        } :: items ->
        find_value items in

      find_value in

   let mask_description =
     match mask_description_value_option with
     | Some descr -> host_string_of_deep_value descr
     | None -> "?" in

   let mask_params_value_option =
     find_mask_params_value_in_object_items "Parameters"
       blk_object.deep_object_items in

   let mask_params =
     match mask_params_value_option with
     | None -> []
     | Some mask_params -> mask_params in

   let mask = {
       mask_description = mask_description;
       mask_params = mask_params;
(*    (host_ident * param_mask_value) list *)
    } in

    let add_mask_display code =
      match mask_display_value_option with
      | None -> code
      | Some mask_display_value ->
        let mask_display =
          host_string_of_deep_value mask_display_value in
        Set_block_icon (block_id, mask_display) :: code in

    let add_mask_script code =
      match script_value_option with
      | None ->
        Say.debug (Printf.sprintf
          "No script defined in mask for block %s"
          (string_of_scicos_block_ident block_id));
        code
      | Some script_value ->
        let script =
          Mdl_basics_to_explicit_ast.string_of_deep_value
             "invalid deep value for a script" script_value in
        Say.debug (Printf.sprintf
          "Script in mask %S added to context for block %s"
          script
          (string_of_scicos_block_ident block_id));
        Set_diagram_context (super_scsm_id, Context_code script) ::
        code in

    Set_block_mask (block_id, mask) ::
    add_mask_display (add_mask_script code)

  | Some _ -> code

and mask_super_block block_id super_scsm_id bindings code =
  let ebb = bindings.explicit_block_specific_binding_table in
  let is_field = Hashtbl.mem ebb in
  let find_field = Hashtbl.find ebb in

  if not (is_field "MaskValueString") then code else

  let mask, script = get_mask_and_context is_field find_field in

  Set_block_mask (block_id, mask) ::
  (match script with
   | None ->
     Say.debug (Printf.sprintf
       "No script defined in mask for block %s"
       (string_of_scicos_block_ident block_id));
     code
   | Some script ->
     Say.debug (Printf.sprintf
       "Script in mask %S added to context for block %s"
       script (string_of_scicos_block_ident block_id));
     Set_diagram_context (super_scsm_id, Context_code script) ::
     code)

and compile_sub_system index funs = function
  | {
      explicit_system_name = system_name;
      explicit_system_location = system_location;
      explicit_system_bindings = _explicit_binding_table;
      explicit_system_blocks = explicit_blocks;
      explicit_system_lines = explicit_lines;
      explicit_system_annotations = explicit_annotations;
    } ->

    let index, sub_system_function_ident =
      make_sub_system_function_ident index in

    let table = Mdl_translation.new_translation_table () in

    let scsm_id =
      Mdl_translation.get_diagram_ident table
    and block_id =
      Mdl_translation.get_block_ident table in

    let index, funs, code_blocks =
      compile_blocks table system_location index funs explicit_blocks in
    let code_lines =
      compile_lines table scsm_id explicit_lines in
    let code_annotations =
      compile_annotations table scsm_id block_id system_location
        explicit_annotations in
    let zoom_factor = 1.0 in
    let sci_color = scicos_color Deep_white in
    let sci_location = scicos_location system_location in

    let code_graphics = [
      Instantiate_diagram (scsm_id);
      Set_diagram_bg_color (scsm_id, sci_color);
      Set_diagram_3d (scsm_id, true);
      Set_diagram_zoom (scsm_id, zoom_factor);
      Set_diagram_location (scsm_id, sci_location);
      Set_diagram_name (scsm_id, system_name);
    ] in

    let function_code =
      concat (list code_graphics)
        (concat code_blocks
           (concat code_lines
              code_annotations)) in

    index,
    sub_system_function_ident,
    Define_function (
      scsm_id, sub_system_function_ident, [], function_code) ::
    funs
;;

let compile_explicit_system _model_name explicit_system =
  let _, sub_system_function_ident, system_funs =
    compile_sub_system 0 [] explicit_system in
  sub_system_function_ident, system_funs
;;

(** Returns a string out of an input channel. *)
let string_of_ic ic =
 let l = in_channel_length ic in
 let buf = String.create 1024 in
 let res = Buffer.create l in
 try
  while true do
   let n = input ic buf 0 1024 in
   if n = 0 then raise Exit else
   Buffer.add_substring res buf 0 n
  done;
  Buffer.contents res
 with Exit -> Buffer.contents res
;;

let file_contents fname =
  if not (Path.exists fname) then
    Say.fatal_error (Printf.sprintf
      "enable to find companion file %S" fname) else
  let efname = Path.find fname in
  Path.with_explicit_in_file efname string_of_ic
;;

let add_companion_file model_ident code =
  match Configuration.get_companion_source_file_option () with
  | None -> code
  | Some fname ->
    let instrs = file_contents fname in
    Set_model_prelude (model_ident, instrs) :: code
;;

let add_model_prelude = add_companion_file

and add_init_fcn model_ident bindings code =
  let ifi = "InitFcn" in
  if not (Hashtbl.mem bindings ifi) then code else
  let instrs =
    host_string_of_deep_value (Hashtbl.find bindings ifi) in
  Set_model_init_fcn (model_ident, instrs) :: code

and add_close_fcn model_ident bindings code =
  let ifi = "CloseFcn" in
  if not (Hashtbl.mem bindings ifi) then code else
  let instrs =
    host_string_of_deep_value (Hashtbl.find bindings ifi) in
  Set_model_close_fcn (model_ident, instrs) :: code

and add_preload_fcn model_ident bindings code =
  let ifi = "PreLoadFcn" in
  if not (Hashtbl.mem bindings ifi) then code else
  let instrs =
    host_string_of_deep_value (Hashtbl.find bindings ifi) in
  Set_model_preload_fcn (model_ident, instrs) :: code

and add_postload_fcn model_ident bindings code =
  let ifi = "PostLoadFcn" in
  if not (Hashtbl.mem bindings ifi) then code else
  let instrs =
    host_string_of_deep_value (Hashtbl.find bindings ifi) in
  Set_model_postload_fcn (model_ident, instrs) :: code

and add_presave_fcn model_ident bindings code =
  let ifi = "PreSaveFcn" in
  if not (Hashtbl.mem bindings ifi) then code else
  let instrs =
    host_string_of_deep_value (Hashtbl.find bindings ifi) in
  Set_model_presave_fcn (model_ident, instrs) :: code

and add_postsave_fcn model_ident bindings code =
  let ifi = "PostSaveFcn" in
  if not (Hashtbl.mem bindings ifi) then code else
  let instrs =
    host_string_of_deep_value (Hashtbl.find bindings ifi) in
  Set_model_postsave_fcn (model_ident, instrs) :: code

and add_start_fcn model_ident bindings code =
  let ifi = "StartFcn" in
  if not (Hashtbl.mem bindings ifi) then code else
  let instrs =
    host_string_of_deep_value (Hashtbl.find bindings ifi) in
  Set_model_start_fcn (model_ident, instrs) :: code

and add_stop_fcn model_ident bindings code =
  let ifi = "StopFcn" in
  if not (Hashtbl.mem bindings ifi) then code else
  let instrs =
    host_string_of_deep_value (Hashtbl.find bindings ifi) in
  Set_model_stop_fcn (model_ident, instrs) :: code
;;

let add_solver_parameters model_ident ac code =
  match ac with
  | None -> code
  | Some ac ->
    let cmps = ac.deep_configuration_vendor_components in
    let solver_cfg = List.assoc "SolverCC" cmps in

    let find_value_in_solver_cfg k = find_deep_value k solver_cfg in

    let find_host_value_in_solver_cfg k =
      Mdl_translation.host_string_of_deep_value
        (find_value_in_solver_cfg k) in

    let final_simulation_time =
      find_host_value_in_solver_cfg "StopTime" in

    let scicos_simulation_parameters = {
      ssp_abs_tol = find_host_value_in_solver_cfg "AbsTol";
      ssp_rel_tol = find_host_value_in_solver_cfg "RelTol";
      ssp_tim_tol =
        Mdl_translation.host_string_of_deep_value
          (Deep_string "auto");
      ssp_delta_t = final_simulation_time;
      ssp_rt_scale =
        Mdl_translation.host_string_of_deep_value
          (Deep_string "0");
      ssp_solver = find_host_value_in_solver_cfg "Solver";
      ssp_max_step = find_host_value_in_solver_cfg "MaxStep";
    } in
    Set_model_final_simulation_time (model_ident, Sv final_simulation_time) ::
    Set_model_solver_parameters (model_ident, scicos_simulation_parameters) ::
    code
;;

let rec compile_model = function
  | {
      explicit_model_body = explicit_model_body;
      explicit_matdata = _matdata_records;
      explicit_stateflow = _stateflow_section_items;
    } ->
    compile_model_body explicit_model_body

and compile_model_body = function
  | {
      explicit_model_name = model_name;
      explicit_model_configuration = {
        explicit_graphical_parameters = _;
        explicit_configuration_bindings = bindings;
        explicit_vendor_bindings = _;
        explicit_active_configuration = ac;
        explicit_configurations = _;
        explicit_configuration_set_section = _;
      };
      explicit_model_workspace = explicit_model_workspace;
      explicit_model_system = explicit_system;
    } ->
    let sub_system_function_ident, system_funs =
      compile_explicit_system model_name explicit_system in

    let model_ident = Smi model_name in

    let workspace_instruction =
      Set_model_workspace (model_ident, explicit_model_workspace) in

    let context_code =
      List.fold_left (fun f g -> g f)
        [ workspace_instruction ]
        [
          add_model_prelude model_ident;
          add_init_fcn model_ident bindings;
          add_close_fcn model_ident bindings;
          add_preload_fcn model_ident bindings;
          add_postload_fcn model_ident bindings;
          add_presave_fcn model_ident bindings;
          add_postsave_fcn model_ident bindings;
          add_start_fcn model_ident bindings;
          add_stop_fcn model_ident bindings;
          add_solver_parameters model_ident ac;
        ] in

    let postlude =
      Set_function_call (Si model_name, sub_system_function_ident, []) ::
      context_code @ [
        Evaluate_model
          (model_ident, Si (Configuration.get_model_target_ident ()));
      ] in

    concat
      (list (List.rev system_funs))
      (list postlude)
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
