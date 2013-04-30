(***********************************************************************)
(*                                                                     *)
(*                        SciCos compiler                              *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2009 INRIA                                               *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)
(* $Id$ *)

(*open Mdl_basics_print;;*)
open Hash_table;;
open Mdl_ast;;

open Name   ;;

open Ident;;

open Mdl_basics;;

open Format;;
open Lib_pp;;

let print_name ppf n = fprintf ppf "%s" n;;
let print_ident = print_name;;
let print_font_name = print_name;;

let print_natural = print_quoted_int;;

let rec print_model_name = print_name

and print_prop_name = print_name

and print_block_name = print_name

and print_block_source_block = print_path

and print_block_source_type = print_name

and print_block_sid = print_natural

and print_port_name = print_name

and print_line_name = print_name

and print_config_name = print_name

and print_backupclass_name = print_name

and print_system_name = print_name

and print_array_name = print_name

and print_annotation_name = print_name

and print_ui_name = print_name
;;

let rec print_tag = print_name

and print_mirror = print_bool
;;

let rec print_line_type ppf = function  | Connection -> fprintf ppf "%s" "Connection"

and print_connect_type ppf = function
  | Dest_src -> fprintf ppf "%s" "Dest_src" | Dest_dest -> fprintf ppf "%s" "Dest_dest"
  | Src_dest -> fprintf ppf "%s" "Src_dest" | Src_src -> fprintf ppf "%s" "Src_src"

and print_array_type ppf = function
  | Struct -> fprintf ppf "%s" "Struct" | Cell -> fprintf ppf "%s" "Cell"
  | Handle -> fprintf ppf "%s" "Handle"
;;

let rec print_block_type ppf = function
  | Interpolation_n_D -> fprintf ppf "%s" "Interpolation_n_D"
  | Lookup_n_D -> fprintf ppf "%s" "Lookup_n_D" | M_S_Function -> fprintf ppf "%s" "M_S_Function"
  | S_Function -> fprintf ppf "%s" "S_Function" | Abs -> fprintf ppf "%s" "Abs"
  | ActionPort -> fprintf ppf "%s" "ActionPort" | Assignment -> fprintf ppf "%s" "Assignment"
  | Backlash -> fprintf ppf "%s" "Backlash" | Bias -> fprintf ppf "%s" "Bias"
  | BusAssignment -> fprintf ppf "%s" "BusAssignment"
  | BusCreator -> fprintf ppf "%s" "BusCreator" | BusSelector -> fprintf ppf "%s" "BusSelector"
  | Clock -> fprintf ppf "%s" "Clock"
  | CombinatorialLogic -> fprintf ppf "%s" "CombinatorialLogic"
  | ComplexToMagnitudeAngle -> fprintf ppf "%s" "ComplexToMagnitudeAngle"
  | ComplexToRealImag -> fprintf ppf "%s" "ComplexToRealImag"
  | Concatenate -> fprintf ppf "%s" "Concatenate" | Constant -> fprintf ppf "%s" "Constant"
  | DataStoreMemory -> fprintf ppf "%s" "DataStoreMemory"
  | DataStoreRead -> fprintf ppf "%s" "DataStoreRead"
  | DataStoreWrite -> fprintf ppf "%s" "DataStoreWrite"
  | DataTypeConversion -> fprintf ppf "%s" "DataTypeConversion"
  | DeadZone -> fprintf ppf "%s" "DeadZone" | Demux -> fprintf ppf "%s" "Demux"
  | Derivative -> fprintf ppf "%s" "Derivative" | DigitalClock -> fprintf ppf "%s" "DigitalClock"
  | DiscreteFilter -> fprintf ppf "%s" "DiscreteFilter"
  | DiscreteFir -> fprintf ppf "%s" "DiscreteFir"
  | DiscreteIntegrator -> fprintf ppf "%s" "DiscreteIntegrator"
  | DiscretePulseGenerator -> fprintf ppf "%s" "DiscretePulseGenerator"
  | DiscreteStateSpace -> fprintf ppf "%s" "DiscreteStateSpace"
  | DiscreteTransferFcn -> fprintf ppf "%s" "DiscreteTransferFcn"
  | DiscreteZeroPole -> fprintf ppf "%s" "DiscreteZeroPole"
  | Display -> fprintf ppf "%s" "Display" | DotProduct -> fprintf ppf "%s" "DotProduct"
  | EnablePort -> fprintf ppf "%s" "EnablePort" | Fcn -> fprintf ppf "%s" "Fcn"
  | FrameConversion -> fprintf ppf "%s" "FrameConversion" | From -> fprintf ppf "%s" "From"
  | FromFile -> fprintf ppf "%s" "FromFile" | FromWorkspace -> fprintf ppf "%s" "FromWorkspace"
  | Gain -> fprintf ppf "%s" "Gain" | Goto -> fprintf ppf "%s" "Goto"
  | GotoTagVisibility -> fprintf ppf "%s" "GotoTagVisibility"
  | Ground -> fprintf ppf "%s" "Ground" | HitCross -> fprintf ppf "%s" "HitCross"
  | If -> fprintf ppf "%s" "If" | InitialCondition -> fprintf ppf "%s" "InitialCondition"
  | Inport -> fprintf ppf "%s" "Inport" | InportShadow -> fprintf ppf "%s" "InportShadow"
  | Integrator -> fprintf ppf "%s" "Integrator" | Logic -> fprintf ppf "%s" "Logic"
  | Lookup -> fprintf ppf "%s" "Lookup" | Lookup2D -> fprintf ppf "%s" "Lookup2D"
  | LookupNDDirect -> fprintf ppf "%s" "LookupNDDirect"
  | MATLABFcn -> fprintf ppf "%s" "MATLABFcn"
  | MagnitudeAngleToComplex -> fprintf ppf "%s" "MagnitudeAngleToComplex"
  | Math -> fprintf ppf "%s" "Math" | Memory -> fprintf ppf "%s" "Memory"
  | Merge -> fprintf ppf "%s" "Merge" | MinMax -> fprintf ppf "%s" "MinMax"
  | ModelReference -> fprintf ppf "%s" "ModelReference"
  | MultiPortSwitch -> fprintf ppf "%s" "MultiPortSwitch" | Mux -> fprintf ppf "%s" "Mux"
  | Outport -> fprintf ppf "%s" "Outport" | PMComponent -> fprintf ppf "%s" "PMComponent"
  | PMIOPort -> fprintf ppf "%s" "PMIOPort"
  | PermuteDimensions -> fprintf ppf "%s" "PermuteDimensions"
  | Polyval -> fprintf ppf "%s" "Polyval" | PreLookup -> fprintf ppf "%s" "PreLookup"
  | Probe -> fprintf ppf "%s" "Probe" | Product -> fprintf ppf "%s" "Product"
  | Quantizer -> fprintf ppf "%s" "Quantizer" | RandomNumber -> fprintf ppf "%s" "RandomNumber"
  | RateLimiter -> fprintf ppf "%s" "RateLimiter"
  | RateTransition -> fprintf ppf "%s" "RateTransition"
  | RealImagToComplex -> fprintf ppf "%s" "RealImagToComplex"
  | Reference -> fprintf ppf "%s" "Reference"
  | RelationalOperator -> fprintf ppf "%s" "RelationalOperator"
  | Relay -> fprintf ppf "%s" "Relay" | Reshape -> fprintf ppf "%s" "Reshape"
  | Rounding -> fprintf ppf "%s" "Rounding" | SampleTimeMath -> fprintf ppf "%s" "SampleTimeMath"
  | Saturate -> fprintf ppf "%s" "Saturate" | Scope -> fprintf ppf "%s" "Scope"
  | Selector -> fprintf ppf "%s" "Selector"
  | SignalGenerator -> fprintf ppf "%s" "SignalGenerator"
  | SignalSpecification -> fprintf ppf "%s" "SignalSpecification"
  | SignalViewerScope -> fprintf ppf "%s" "SignalViewerScope"
  | Signum -> fprintf ppf "%s" "Signum" | Sin -> fprintf ppf "%s" "Sin"
  | Squeeze -> fprintf ppf "%s" "Squeeze" | StateSpace -> fprintf ppf "%s" "StateSpace"
  | Step -> fprintf ppf "%s" "Step" | Stop -> fprintf ppf "%s" "Stop"
  | SubSystem -> fprintf ppf "%s" "SubSystem" | Sum -> fprintf ppf "%s" "Sum"
  | Switch -> fprintf ppf "%s" "Switch" | SwitchCase -> fprintf ppf "%s" "SwitchCase"
  | Terminator -> fprintf ppf "%s" "Terminator" | ToFile -> fprintf ppf "%s" "ToFile"
  | ToWorkspace -> fprintf ppf "%s" "ToWorkspace" | TransferFcn -> fprintf ppf "%s" "TransferFcn"
  | TransportDelay -> fprintf ppf "%s" "TransportDelay"
  | TriggerPort -> fprintf ppf "%s" "TriggerPort"
  | Trigonometry -> fprintf ppf "%s" "Trigonometry" | UnaryMinus -> fprintf ppf "%s" "UnaryMinus"
  | UniformRandomNumber -> fprintf ppf "%s" "UniformRandomNumber"
  | UnitDelay -> fprintf ppf "%s" "UnitDelay"
  | VariableTransportDelay -> fprintf ppf "%s" "VariableTransportDelay"
  | Width -> fprintf ppf "%s" "Width" | ZeroOrderHold -> fprintf ppf "%s" "ZeroOrderHold"
  | ZeroPole -> fprintf ppf "%s" "ZeroPole"
;;

(* in fact i > 0 *)
let rec print_natural = print_quoted_int;;

let rec print_file_name = print_quoted_string;;

let mdl_string_to_scilab s =
  (* ' -> \039\039 (quote quote) *)
  (* " -> \034\034 (doublequote doublequote) *)
  (*
     For instance
     "x'" -> "x''"
     " -> ""
  *)
  let len = String.length s in
  let b = Buffer.create (len + 10) in
  for i = 0 to len - 1 do
    match s.[i] with
    | '\'' -> Buffer.add_string b "\'\'"
    | '\"' -> Buffer.add_string b "\"\""
    | c -> Buffer.add_char b c
  done;
  Buffer.contents b
;;

let rec print_mdl_string ppf (s, l_s) =
  let rec pr_list ppf = function
  | [] -> ()
  | [s] ->
    fprintf ppf "'%s'" (mdl_string_to_scilab s)
  | s :: l ->
    fprintf ppf "'%s';@ " (mdl_string_to_scilab s);
    pr_list ppf l in

  fprintf ppf "@[<1>[%a]@]" pr_list (s :: l_s)
;;

(* Polymorphic [ident_binding] type constructor is defined in
  module basics/[Mdl_basics] *)

let print_ident_binding print_val ppf bdg =
  fprintf ppf
    "{@ bound_ident =@ %a;@ bound_value =@ %a;@ }"
    print_ident bdg.bound_ident
    print_val bdg.bound_value
;;

let rec print_binding ppf =
  (function i_m -> print_ident_binding (print_model_value) ppf i_m)

and print_model_value ppf = function
  | Value_simple s ->
     fprintf ppf "@[<1>(Value_simple@ %a)@]" print_simple_value s
  | Value_ident i ->
     fprintf ppf "@[<1>(Value_ident@ %a)@]" print_ident i
  | Value_bindings b ->
     fprintf ppf "@[<1>(Value_bindings@ %a)@]" print_bindings b
  | Value_vector s ->
     fprintf ppf "@[<1>(Value_vector@ %a)]" print_simple_values s
  | Value_array m ->
     fprintf ppf "@[<1>(Value_array@ %a)]" print_model_values m

and mdl_bool_to_scilab = function
  | true -> "%t"
  | false -> "%f"

and print_simple_value ppf = function
  | Bool b -> fprintf ppf "%s" (mdl_bool_to_scilab b)
  | Float s -> fprintf ppf "%s" s
  | Int s -> fprintf ppf "%s" s
  | String s -> fprintf ppf "%s" (mdl_string_to_scilab s)
  | Mdl_string m -> print_mdl_string m

and print_bindings ppf = (function l_b -> print_list (print_binding) ppf l_b)

and print_simple_values ppf =
  (function l_s -> print_list (print_simple_value) ppf l_s)

and print_model_values ppf = (function l_m -> print_list (print_model_value) ppf l_m);;

let rec print_poly_annotation_default pr_font_and_color ppf = function
  | Horizontal_alignment h ->
     fprintf ppf "@[<1>(Horizontal_alignment@ %a)@]" print_horizontal_alignment h
  | Text_as_click_cb b ->
     fprintf ppf "@[<1>(Text_as_click_cb@ %a)@]" print_bool b
  | Vertical_alignment v ->
     fprintf ppf "@[<1>(Vertical_alignment@ %a)@]" print_vertical_alignment v
  | Font_and_color f ->
     fprintf ppf "@[<1>(Font_and_color@ %a)@]" pr_font_and_color f

and print_horizontal_alignment ppf = function
  | Center -> fprintf ppf "%s" "Center" | Left -> fprintf ppf "%s" "Left"
  | Right -> fprintf ppf "%s" "Right"

and print_vertical_alignment ppf = function
  | Top -> fprintf ppf "%s" "Top" | Middle -> fprintf ppf "%s" "Middle"
  | Bottom -> fprintf ppf "%s" "Bottom"
;;

let rec print_font_item ppf = function
  | Font_angle s ->
     fprintf ppf "@[<1>(Font_angle@ %a)@]" print_quoted_string s
  | Font_name f ->
     fprintf ppf "@[<1>(Font_name@ %a)@]" print_font_name f
  | Font_size n ->
     fprintf ppf "@[<1>(Font_size@ %a)@]" print_natural n
  | Font_weight s ->
     fprintf ppf "@[<1>(Font_weight@ %a)@]" print_quoted_string s

and print_font_items ppf = (function l_f -> print_list (print_font_item) ppf l_f)
;;

let rec print_font_and_color ppf = function
  | Background c ->
     fprintf ppf "@[<1>(Background@ %a)@]" print_color c
  | Drop_shadow b ->
     fprintf ppf "@[<1>(Drop_shadow@ %a)]" print_bool b
  | Font_item f ->
     fprintf ppf "@[<1>(Font_item@ %a)@]" print_font_item f
  | Foreground c ->
     fprintf ppf "@[<1>(Foreground@ %a)@]" print_color c

and print_color = print_quoted_string
;;

let rec print_block_default ppf = function
  | Block_mirror m ->
     fprintf ppf "@[<1>(%s@ " "Block_mirror"; print_mirror m; fprintf ppf ")@]"
  | Block_name_placement s ->
     fprintf ppf "@[<1>(%s@ " "Block_name_placement"; print_quoted_string s;
     fprintf ppf ")@]"
  | Block_orientation s ->
     fprintf ppf "@[<1>(%s@ " "Block_orientation"; print_quoted_string s;
     fprintf ppf ")@]"
  | Block_rotation n ->
     fprintf ppf "@[<1>(%s@ " "Block_rotation"; print_natural n; fprintf ppf ")@]"
  | Block_show_name b ->
     fprintf ppf "@[<1>(%s@ " "Block_show_name"; print_bool b; fprintf ppf ")@]"
  | Block_font_and_color f ->
     fprintf ppf "@[<1>(%s@ " "Block_font_and_color"; print_font_and_color f;
     fprintf ppf ")@]"

and print_block_defaults ppf =
  (function l_b -> print_list (print_block_default) ppf l_b)
;;

let rec print_block_parameter_defaults ppf = function
  {block_type = b; parameter_defaults = b0; } ->
    fprintf ppf "@[<1>{"; fprintf ppf "@[<1>block_type =@ "; print_block_type b;
    fprintf ppf ";@]@ "; fprintf ppf "@[<1>parameter_defaults =@ "; print_bindings b0;
    fprintf ppf ";@]@ "; fprintf ppf "@,}@]"

and print_block_parameter_defaults_list ppf =
  (function l_b -> print_list (print_block_parameter_defaults) ppf l_b)
;;

let rec print_line_default ppf = function
  | Line_font_item f ->
     fprintf ppf "@[<1>(%s@ " "Line_font_item"; print_font_item f; fprintf ppf ")@]"

and print_line_defaults ppf =
  (function l_l -> print_list (print_line_default) ppf l_l)
;;

let rec print_annotation_default ppf =
  (function p_f -> print_poly_annotation_default (print_font_and_color) ppf p_f)

and print_annotation_defaults ppf =
  (function l_a -> print_list (print_annotation_default) ppf l_a)
;;

let rec print_line ppf = function
  | Line l -> fprintf ppf "@[<1>(%s@ " "Line"; print_line_items l; fprintf ppf ")@]"

and print_line_items ppf = (function l_l -> print_list (print_line_item) ppf l_l)

and print_line_item ppf = function
  | Line_name l ->
     fprintf ppf "@[<1>(%s@ " "Line_name"; print_line_name l; fprintf ppf ")@]"
  | Line_type l ->
     fprintf ppf "@[<1>(%s@ " "Line_type"; print_line_type l; fprintf ppf ")@]"
  | Line_labels l ->
     fprintf ppf "@[<1>(%s@ " "Line_labels"; print_labels l; fprintf ppf ")@]"
  | Line_points p ->
     fprintf ppf "@[<1>(%s@ " "Line_points"; print_points p; fprintf ppf ")@]"
  | Line_source s ->
     fprintf ppf "@[<1>(%s@ " "Line_source"; print_source s; fprintf ppf ")@]"
  | Line_target t ->
     fprintf ppf "@[<1>(%s@ " "Line_target"; print_target t; fprintf ppf ")@]"
  | Line_default l ->
     fprintf ppf "@[<1>(%s@ " "Line_default"; print_line_default l; fprintf ppf ")@]"

and print_source ppf = function
  | Source c -> fprintf ppf "@[<1>(%s@ " "Source"; print_connector c; fprintf ppf ")@]"

and print_connector ppf = function
  {connector_block = b; connector_port = p; } ->
    fprintf ppf "@[<1>{"; fprintf ppf "@[<1>connector_block =@ "; print_block_name b;
    fprintf ppf ";@]@ "; fprintf ppf "@[<1>connector_port =@ "; print_port_value p;
    fprintf ppf ";@]@ "; fprintf ppf "@,}@]"

and print_port_value ppf = function
  | Port_trigger -> fprintf ppf "%s" "Port_trigger"
  | Port_enable -> fprintf ppf "%s" "Port_enable"
  | Port_number n ->
     fprintf ppf "@[<1>(%s@ " "Port_number"; print_natural n; fprintf ppf ")@]"
  | Port_ident i ->
     fprintf ppf "@[<1>(%s@ " "Port_ident"; print_ident i; fprintf ppf ")@]"

and print_target ppf = function
  | Target_destination d ->
     fprintf ppf "@[<1>(%s@ " "Target_destination"; print_destination d;
     fprintf ppf ")@]"
  | Target_branch b ->
     fprintf ppf "@[<1>(%s@ " "Target_branch"; print_branch b; fprintf ppf ")@]"

and print_destination ppf = function
  | Destination c ->
     fprintf ppf "@[<1>(%s@ " "Destination"; print_connector c; fprintf ppf ")@]"

and print_branch ppf = function
  | Branch b ->
     fprintf ppf "@[<1>(%s@ " "Branch"; print_branch_items b; fprintf ppf ")@]"

and print_branch_item ppf = function
  | Branch_labels l ->
     fprintf ppf "@[<1>(%s@ " "Branch_labels"; print_labels l; fprintf ppf ")@]"
  | Branch_type c ->
     fprintf ppf "@[<1>(%s@ " "Branch_type"; print_connect_type c; fprintf ppf ")@]"
  | Branch_source s ->
     fprintf ppf "@[<1>(%s@ " "Branch_source"; print_source s; fprintf ppf ")@]"
  | Branch_target t ->
     fprintf ppf "@[<1>(%s@ " "Branch_target"; print_target t; fprintf ppf ")@]"
  | Branch_points p ->
     fprintf ppf "@[<1>(%s@ " "Branch_points"; print_points p; fprintf ppf ")@]"

and print_branch_items ppf = (function l_b -> print_list (print_branch_item) ppf l_b)

and print_points ppf =
  (function a_a_i -> print_array (print_array (print_quoted_int)) ppf a_a_i)

and print_labels ppf =
  (function a_a_i -> print_array (print_array (print_quoted_int)) ppf a_a_i)

and print_lines ppf = (function l_l -> print_list (print_line) ppf l_l)
;;

let rec print_annotation ppf = function
  | Annotation a ->
     fprintf ppf "@[<1>(Annotation@ %a)@]" print_annotation_items a

and print_annotation_items ppf =
  (function l_a -> print_list (print_annotation_item) ppf l_a)

and print_annotation_item ppf = function
  | Annotation_name n ->
     fprintf ppf "@[<1>(%s@ " "Annotation_name"; print_name n; fprintf ppf ")@]"
  | Annotation_position p ->
     fprintf ppf "@[<1>(%s@ " "Annotation_position"; print_position p;
     fprintf ppf ")@]"
  | Annotation_default a ->
     fprintf ppf "@[<1>(%s@ " "Annotation_default"; print_annotation_default a;
     fprintf ppf ")@]"

and print_position = print_naturals

and print_naturals ppf = (function l_n -> print_list (print_natural) ppf l_n)

and print_annotations = print_list (print_annotation)
;;

let rec print_array_description ppf = function
  {array_type = a; array_dimension = d; array_bindings = a0;
   array_propname = p;
  } ->
    fprintf ppf "@[<1>{"; fprintf ppf "@[<1>array_type =@ "; print_array_type a;
    fprintf ppf ";@]@ "; fprintf ppf "@[<1>array_dimension =@ "; print_dimension d;
    fprintf ppf ";@]@ "; fprintf ppf "@[<1>array_bindings =@ "; print_array_items a0;
    fprintf ppf ";@]@ "; fprintf ppf "@[<1>array_propname =@ "; print_prop_name p;
    fprintf ppf ";@]@ "; fprintf ppf "@,}@]"

and print_dimension = print_simple_value

and print_array_items = print_list (print_array_item)

and print_array_item ppf = function
  | Array_name a ->
     fprintf ppf "@[<1>(%s@ " "Array_name"; print_array_name a; fprintf ppf ")@]"
  | Array_binding b ->
     fprintf ppf "@[<1>(%s@ " "Array_binding"; print_binding b; fprintf ppf ")@]"
  | Array_vendor_binding (v, c, v0) ->
     fprintf ppf "@[<1>(%s@ " "Array_vendor_binding"; fprintf ppf "@[<1>(";
     print_vendor_name v; fprintf ppf ",@ "; print_config_name c; fprintf ppf ",@ ";
     print_vendor_items v0; fprintf ppf ")@]"; fprintf ppf ")@]"
  | Array_configset (v, v0) ->
     fprintf ppf "@[<1>(%s@ " "Array_configset"; fprintf ppf "@[<1>(";
     print_vendor_name v; fprintf ppf ",@ "; print_vendor_items v0; fprintf ppf ")@]";
     fprintf ppf ")@]"
  | Array_sub_array a ->
     fprintf ppf "@[<1>(%s@ " "Array_sub_array"; print_array_description a;
     fprintf ppf ")@]"

and print_vendor_name ppf = function
  | Simulink -> fprintf ppf "%s" "Simulink" | Scicos -> fprintf ppf "%s" "Scicos"
  | Ui u -> fprintf ppf "@[<1>(%s@ " "Ui"; print_ui_name u; fprintf ppf ")@]"

and print_vendor_items = print_list (print_vendor_item)

and print_vendor_item ppf = function
  | Vendor_backupclass b ->
     fprintf ppf "@[<1>(%s@ " "Vendor_backupclass"; print_backupclass_name b;
     fprintf ppf ")@]"
  | Vendor_binding a ->
     fprintf ppf "@[<1>(%s@ " "Vendor_binding"; print_array_item a; fprintf ppf ")@]"
  | Vendor_object_id n ->
     fprintf ppf "@[<1>(%s@ " "Vendor_object_id"; print_natural n; fprintf ppf ")@]"
  | Vendor_propname p ->
     fprintf ppf "@[<1>(%s@ " "Vendor_propname"; print_prop_name p; fprintf ppf ")@]";;

let rec print_block ppf = function
  | Block b -> fprintf ppf "@[<1>(%s@ " "Block"; print_block_items b; fprintf ppf ")@]"

and print_block_items = print_list (print_block_item)

and print_block_item ppf = function
  | Block_type b ->
     fprintf ppf "@[<1>(%s@ " "Block_type"; print_block_type b; fprintf ppf ")@]"
  | Block_name b ->
     fprintf ppf "@[<1>(%s@ " "Block_name"; print_block_name b; fprintf ppf ")@]"
  | Block_source_block b ->
     fprintf ppf "@[<1>(%s@ " "Block_source_block"; print_block_source_block b;
     fprintf ppf ")@]"
  | Block_source_type b ->
     fprintf ppf "@[<1>(%s@ " "Block_source_type"; print_block_source_type b;
     fprintf ppf ")@]"
  | Block_array a ->
     fprintf ppf "@[<1>(%s@ " "Block_array"; print_array_description a;
     fprintf ppf ")@]"
  | Block_system s ->
     fprintf ppf "@[<1>(%s@ " "Block_system"; print_system_section s; fprintf ppf ")@]"
  | Block_port b ->
     fprintf ppf "@[<1>(%s@ " "Block_port"; print_block_port b; fprintf ppf ")@]"
  | Block_ports b ->
     fprintf ppf "@[<1>(%s@ " "Block_ports"; print_block_ports b; fprintf ppf ")@]"
  | Block_position p ->
     fprintf ppf "@[<1>(%s@ " "Block_position"; print_position p; fprintf ppf ")@]"
  | Block_sid b ->
     fprintf ppf "@[<1>(%s@ " "Block_sid"; print_block_sid b; fprintf ppf ")@]"
  | Block_tag s ->
     fprintf ppf "@[<1>(%s@ " "Block_tag"; print_simple_value s; fprintf ppf ")@]"
  | Block_default b ->
     fprintf ppf "@[<1>(%s@ " "Block_default"; print_block_default b; fprintf ppf ")@]"
  | Block_binding b ->
     fprintf ppf "@[<1>(%s@ " "Block_binding"; print_binding b; fprintf ppf ")@]"

and print_block_ports = print_naturals

and print_block_port ppf = function
  {port_number = n; port_name = p; port_bindings = b; } ->
    fprintf ppf "@[<1>{"; fprintf ppf "@[<1>port_number =@ "; print_natural n;
    fprintf ppf ";@]@ "; fprintf ppf "@[<1>port_name =@ "; print_port_name p;
    fprintf ppf ";@]@ "; fprintf ppf "@[<1>port_bindings =@ "; print_bindings b;
    fprintf ppf ";@]@ "; fprintf ppf "@,}@]"

and print_system_section ppf = function
  {system_name = s; system_bindings = b; system_blocks = b0;
   system_lines = l; system_annotations = a;
  } ->
    fprintf ppf "@[<1>{"; fprintf ppf "@[<1>system_name =@ "; print_system_name s;
    fprintf ppf ";@]@ "; fprintf ppf "@[<1>system_bindings =@ "; print_bindings b;
    fprintf ppf ";@]@ "; fprintf ppf "@[<1>system_blocks =@ "; print_blocks b0;
    fprintf ppf ";@]@ "; fprintf ppf "@[<1>system_lines =@ "; print_lines l;
    fprintf ppf ";@]@ "; fprintf ppf "@[<1>system_annotations =@ ";
    print_annotations a; fprintf ppf ";@]@ "; fprintf ppf "@,}@]"

and print_blocks = print_list (print_block)
;;

let rec print_model_section ppf = function
  {model_name = m; configuration_set_parameters = c; model_descriptions = m0;
   configuration_set_section = c0; block_defaults_section = b;
   block_parameter_defaults_section = l_b; annotation_defaults_section = a;
   line_defaults_section = l; system_section = s;
  } ->
    fprintf ppf "@[<1>{"; fprintf ppf "@[<1>model_name =@ "; print_model_name m;
    fprintf ppf ";@]@ "; fprintf ppf "@[<1>configuration_set_parameters =@ ";
    print_configuration_set_parameters c; fprintf ppf ";@]@ ";
    fprintf ppf "@[<1>model_descriptions =@ "; print_model_descriptions m0;
    fprintf ppf ";@]@ "; fprintf ppf "@[<1>configuration_set_section =@ ";
    print_configuration_set_section c0; fprintf ppf ";@]@ ";
    fprintf ppf "@[<1>block_defaults_section =@ "; print_block_defaults b;
    fprintf ppf ";@]@ "; fprintf ppf "@[<1>block_parameter_defaults_section =@ ";
    print_list (print_block_parameter_defaults) l_b; fprintf ppf ";@]@ ";
    fprintf ppf "@[<1>annotation_defaults_section =@ ";
    print_annotation_defaults a; fprintf ppf ";@]@ ";
    fprintf ppf "@[<1>line_defaults_section =@ "; print_line_defaults l;
    fprintf ppf ";@]@ "; fprintf ppf "@[<1>system_section =@ "; print_system_section s;
    fprintf ppf ";@]@ "; fprintf ppf "@,}@]"

and print_configuration_set_parameters =
  print_list (print_configuration_set_parameter)

and print_configuration_set_parameter ppf = function
  | Configuration_graphical_interface g ->
     fprintf ppf "@[<1>(%s@ " "Configuration_graphical_interface";
     print_graphical_interface_items g; fprintf ppf ")@]"
  | Configuration_binding b ->
     fprintf ppf "@[<1>(%s@ " "Configuration_binding"; print_binding b;
     fprintf ppf ")@]"

and print_graphical_interface_items =
  print_list (print_graphical_interface_item)

and print_graphical_interface_item ppf = function
  | Graphical_inport i ->
     fprintf ppf "@[<1>(%s@ " "Graphical_inport"; print_io_port_binding_items i;
     fprintf ppf ")@]"
  | Graphical_inport_number n ->
     fprintf ppf "@[<1>(%s@ " "Graphical_inport_number"; print_natural n;
     fprintf ppf ")@]"
  | Graphical_outport_number n ->
     fprintf ppf "@[<1>(%s@ " "Graphical_outport_number"; print_natural n;
     fprintf ppf ")@]"
  | Graphical_outport i ->
     fprintf ppf "@[<1>(%s@ " "Graphical_outport"; print_io_port_binding_items i;
     fprintf ppf ")@]"
  | Graphical_binding b ->
     fprintf ppf "@[<1>(%s@ " "Graphical_binding"; print_binding b; fprintf ppf ")@]"

and print_io_port_binding_items =
  print_list (print_io_port_binding_item)

and print_io_port_binding_item ppf = function
  | Io_port_name n ->
     fprintf ppf "@[<1>(%s@ " "Io_port_name"; print_name n; fprintf ppf ")@]"
  | Io_port_binding b ->
     fprintf ppf "@[<1>(%s@ " "Io_port_binding"; print_binding b; fprintf ppf ")@]"

and print_model_descriptions = print_list (print_model_description)

and print_model_description = print_array_description

and print_configuration_set_section = print_option (print_configuration_set)

and print_configuration_set ppf = function
  {configuration_vendor = v; configuration_name = c;
   configuration_propname = p; configuration_object_id = n;
  } ->
    fprintf ppf "@[<1>{"; fprintf ppf "@[<1>configuration_vendor =@ ";
    print_vendor_name v; fprintf ppf ";@]@ ";
    fprintf ppf "@[<1>configuration_name =@ "; print_config_name c;
    fprintf ppf ";@]@ "; fprintf ppf "@[<1>configuration_propname =@ ";
    print_prop_name p; fprintf ppf ";@]@ ";
    fprintf ppf "@[<1>configuration_object_id =@ "; print_natural n;
    fprintf ppf ";@]@ "; fprintf ppf "@,}@]";;

let rec print_matdata_section = print_matdata_section_item

and print_matdata_section_item ppf = function
  {matdata_num_records = n; matdata_records = m; } ->
    fprintf ppf "@[<1>{"; fprintf ppf "@[<1>matdata_num_records =@ "; print_natural n;
    fprintf ppf ";@]@ "; fprintf ppf "@[<1>matdata_records =@ ";
    print_matdata_records m; fprintf ppf ";@]@ "; fprintf ppf "@,}@]"

and print_matdata_records = print_list (print_matdata_record)

and print_matdata_record ppf = function
  {matdata_record_tag = t; matdata_record_data = s; } ->
    fprintf ppf "@[<1>{"; fprintf ppf "@[<1>matdata_record_tag =@ "; print_tag t;
    fprintf ppf ";@]@ "; fprintf ppf "@[<1>matdata_record_data =@ ";
    print_quoted_string s; fprintf ppf ";@]@ "; fprintf ppf "@,}@]";;

let rec print_stateflow_section = print_stateflow_section_items

and print_stateflow_section_items = print_list (print_stateflow_section_item)

and print_stateflow_section_item ppf = function
  | Stateflow_machine s ->
     fprintf ppf "@[<1>(%s@ " "Stateflow_machine"; print_stateflow_items s;
     fprintf ppf ")@]"
  | Stateflow_targets s ->
     fprintf ppf "@[<1>(%s@ " "Stateflow_targets"; print_stateflow_items s;
     fprintf ppf ")@]"
  | Stateflow_charts s ->
     fprintf ppf "@[<1>(%s@ " "Stateflow_charts"; print_stateflow_items s;
     fprintf ppf ")@]"
  | Stateflow_states s ->
     fprintf ppf "@[<1>(%s@ " "Stateflow_states"; print_stateflow_items s;
     fprintf ppf ")@]"
  | Stateflow_junctions s ->
     fprintf ppf "@[<1>(%s@ " "Stateflow_junctions"; print_stateflow_items s;
     fprintf ppf ")@]"
  | Stateflow_transitions s ->
     fprintf ppf "@[<1>(%s@ " "Stateflow_transitions"; print_stateflow_items s;
     fprintf ppf ")@]"
  | Stateflow_datas s ->
     fprintf ppf "@[<1>(%s@ " "Stateflow_datas"; print_stateflow_items s;
     fprintf ppf ")@]"
  | Stateflow_instances s ->
     fprintf ppf "@[<1>(%s@ " "Stateflow_instances"; print_stateflow_items s;
     fprintf ppf ")@]"

and print_stateflow_items = print_list (print_stateflow_item)

and print_stateflow_item ppf = function
  | Stateflow_binding b ->
     fprintf ppf "@[<1>(%s@ " "Stateflow_binding"; print_binding b; fprintf ppf ")@]"
  | Stateflow_chart n ->
     fprintf ppf "@[<1>(%s@ " "Stateflow_chart"; print_natural n; fprintf ppf ")@]"
  | Stateflow_machine_ref s ->
     fprintf ppf "@[<1>(%s@ " "Stateflow_machine_ref"; print_simple_value s;
     fprintf ppf ")@]"
;;

let rec print_block_interface_parameters = print_list (print_block_interface_parameter)

and print_block_interface_parameter = print_ident_binding (print_block_interface_parameter_type)

and print_block_interface_parameter_type = print_quoted_string
;;

let rec print_block_interface ppf = function
  {block_interface_type = b; block_interface_source_type = b0;
   block_interface_source_block = b1; block_interface_ports = b2;
   block_interface_parameters = b3;
  } ->
    fprintf ppf "@[<1>{"; fprintf ppf "@[<1>block_interface_type =@ ";
    print_block_type b; fprintf ppf ";@]@ ";
    fprintf ppf "@[<1>block_interface_source_type =@ ";
    print_block_source_type b0; fprintf ppf ";@]@ ";
    fprintf ppf "@[<1>block_interface_source_block =@ ";
    print_block_source_block b1; fprintf ppf ";@]@ ";
    fprintf ppf "@[<1>block_interface_ports =@ "; print_block_ports b2;
    fprintf ppf ";@]@ "; fprintf ppf "@[<1>block_interface_parameters =@ ";
    print_block_interface_parameters b3; fprintf ppf ";@]@ "; fprintf ppf "@,}@]"

and print_interface_section_item ppf = function
  | Block_interfaces l_b ->
     fprintf ppf "@[<1>(%s@ " "Block_interfaces";
     print_list (print_block_interface) l_b; fprintf ppf ")@]"

and print_interface_section = print_interface_section_item
;;

let rec print_implementation_section_item ppf = function
  | Implementation_library m ->
     fprintf ppf "@[<1>(%s@ " "Implementation_library"; print_model_section m;
     fprintf ppf ")@]"
  | Implementation_matdata m ->
     fprintf ppf "@[<1>(%s@ " "Implementation_matdata"; print_matdata_section m;
     fprintf ppf ")@]"
  | Implementation_model m ->
     fprintf ppf "@[<1>(%s@ " "Implementation_model"; print_model_section m;
     fprintf ppf ")@]"
  | Implementation_stateflow s ->
     fprintf ppf "@[<1>(%s@ " "Implementation_stateflow";
     print_stateflow_section s; fprintf ppf ")@]"

and print_implementation_section = print_list (print_implementation_section_item)
;;

let rec print_mdl_file ppf = function
  | Implementation i ->
     fprintf ppf "@[<1>(%s@ " "Implementation"; print_implementation_section i;
     fprintf ppf ")@]"
  | Interface i ->
     fprintf ppf "@[<1>(%s@ " "Interface"; print_interface_section i; fprintf ppf ")@]";;

(* End of Camlpp generated code *)
