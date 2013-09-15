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

open Instructions
open Concat_list
open Genr_block
open Mdl_ast
open Mdl_deep_ast
;;

(** {6 General utilities} *)

let warning w =
  Say.warning (Printf.sprintf
    "in block translation,\
   \n    %s" w)
;;

let fatal_error err =
  Say.fatal_error (Printf.sprintf
    "in block translation,\
   \n    %s" err)
;;

let wrong_type_for ident s ty =
  Say.fatal_error (Printf.sprintf
    "in block translation,\
   \n    identifier %s is bound to %S which is not of type %s"
    ident s ty)
;;

let warning_with_info genr_info w =
  warning (Printf.sprintf
    "%s,\
   \n    %s"
    (Genr_block.block_identity genr_info) w)
;;

let fatal_error_with_info genr_info err =
  fatal_error (Printf.sprintf
    "%s,\
   \n    %s"
    (Genr_block.block_identity genr_info) err)
;;

(** {6 Simulink value retrieving and convertion functions} *)

let exists_argument genr_info ident =
  Hashtbl.mem genr_info.block_arguments ident
;;
let exists_parameter genr_info ident =
  Hashtbl.mem genr_info.block_bindings ident
;;

let raw_get_argument_value genr_info =
(*
 fun ident ->
  let v = Hashtbl.find genr_info.block_arguments ident in
  v.Binding.bound_value
*)
  let bindings = Hash_table.bindings genr_info.block_arguments in
  fun ident ->
    let v = List.assoc ident bindings in
    v.Binding.bound_value
;;

let raw_get_parameter_value genr_info =
(*
 fun ident ->
  let v = Hashtbl.find genr_info.block_bindings ident in
  v.Binding.bound_value
*)
  let bindings = Hash_table.bindings genr_info.block_bindings in
  fun ident ->
    let v = List.assoc ident bindings in
    v.Binding.bound_value
;;

let print_explicit_block_type ppf = function
  | Mdl_basics_explicit_ast.Explicit_block_type b ->
    Format.fprintf ppf "@[<1>block type %a@]%!"
      Mdl_block_types_print.print_block_type b
  | Mdl_basics_explicit_ast.Explicit_block_source_type b ->
    Format.fprintf ppf "@[<1>block source type %a@]%!"
      Mdl_ast_print.print_block_source_type b
;;

let string_of_explicit_block_type ebt =
  let b = Buffer.create 64 in
  let ppf = Format.formatter_of_buffer b in
  print_explicit_block_type ppf ebt;
  Buffer.contents b
;;

let get_argument_value genr_info ident =
  try raw_get_argument_value genr_info ident with
  | Not_found ->
    fatal_error_with_info genr_info
      (Printf.sprintf
         "block must have argument %s"
         ident)
;;

let get_parameter_value genr_info ident =
  try raw_get_parameter_value genr_info ident with
  | Not_found ->
    fatal_error_with_info genr_info
      (Printf.sprintf
         "block must have parameter binding for %s"
         ident)
;;

let scicos_string ident = function
  | Deep_string s -> s
  |(Deep_matrix _ | Deep_vector _ | Deep_bindings _ | Deep_ident _
  | Deep_int _ | Deep_float _ | Deep_bool _) ->
    wrong_type_for ident "?" "string"
;;

let scicos_bool ident = function
  | Deep_bool b -> b
  | Deep_string ("on" | "off" as s) ->
    warning
      (Printf.sprintf "Implicit coercion of string %S to a boolean" s);
    s = "on"
  |(Deep_string _ | Deep_matrix _ | Deep_vector _ | Deep_bindings _
  | Deep_ident _ | Deep_int _ | Deep_float _) ->
    wrong_type_for ident "?" "bool"
;;

let scicos_int ident = function
  | Deep_int i -> int_of_string i
  | Deep_string s ->
    begin
    try
      let i = int_of_string s in
      warning
        (Printf.sprintf "Implicit coercion of string %S to an integer" s);
      i
    with
    | Failure _ -> wrong_type_for ident s "int"
    end
  |(Deep_matrix _ | Deep_vector _ | Deep_bindings _
  | Deep_ident _ | Deep_float _ | Deep_bool _) ->
    wrong_type_for ident "?" "int"
;;

let scicos_float ident = function
  | Deep_float i -> float_of_string i
  | Deep_string s ->
    begin
    try
      let i = float_of_string s in
      warning
        (Printf.sprintf "Implicit coercion of string %S to a float" s);
      i
    with
    | Failure _ -> wrong_type_for ident s "float"
    end
  |(Deep_matrix _ | Deep_vector _ | Deep_bindings _
  | Deep_ident _ | Deep_int _ | Deep_bool _) ->
    wrong_type_for ident "?" "float"
;;

let scicos_vector ident = function
  | Deep_vector v -> Array.of_list v
  |(Deep_matrix _ | Deep_bindings _ | Deep_ident _
  | Deep_int _ | Deep_string _ | Deep_float _ | Deep_bool _) ->
    wrong_type_for ident "?" "vector"
;;

let scicos_int_vector ident dv =
  let v = scicos_vector ident dv in
  Array.map (scicos_int ident) v
;;

let raw_get_argument_value_string genr_info ident =
  scicos_string ident (raw_get_argument_value genr_info ident)
;;

let raw_get_parameter_value_string genr_info ident =
  scicos_string ident (raw_get_parameter_value genr_info ident)
;;

let raw_get_argument_value_bool genr_info ident =
  scicos_bool ident (raw_get_argument_value genr_info ident)
;;

let raw_get_argument_value_int genr_info ident =
  scicos_int ident (raw_get_argument_value genr_info ident)
;;

let raw_get_argument_value_float genr_info ident =
  scicos_float ident (raw_get_argument_value genr_info ident)
;;

let raw_get_argument_value_int_vector genr_info ident =
  scicos_int_vector ident (raw_get_argument_value genr_info ident)
;;

let get_argument_value_string genr_info ident =
  scicos_string ident (get_argument_value genr_info ident)
;;

let get_parameter_value_string genr_info ident =
  scicos_string ident (get_parameter_value genr_info ident)
;;

let get_argument_value_bool genr_info ident =
  scicos_bool ident (get_argument_value genr_info ident)
;;

let get_argument_value_int genr_info ident =
  scicos_int ident (get_argument_value genr_info ident)
;;

let get_argument_value_float genr_info ident =
  scicos_float ident (get_argument_value genr_info ident)
;;

let get_argument_value_int_vector genr_info ident =
  scicos_int_vector ident (get_argument_value genr_info ident)
;;

let get_relop_value genr_info relop =
  let relop =
    match get_argument_value_string genr_info relop with
    | "==" -> 0
    | "~=" -> 1
    | "<" -> 2
    | "<=" -> 3
    | ">" -> 4
    | ">=" -> 5
    | s ->
      fatal_error_with_info genr_info
        (Printf.sprintf
           "unknown comparison operator %S"
           s) in
  Ss (string_of_int relop)
;;

(** {6 Simulink to Scicos type correspondance} *)

let scicos_out_data_type = function
  | Mdl_deep_ast.Deep_string ("double" | "float(\'double\')") -> 1
  | Mdl_deep_ast.Deep_string ("single" | "float(\'single\')") ->
    warning (
      "out data type single is not supported, double is used instead.");
    1
  | Mdl_deep_ast.Deep_string ("int8" | "int(8)") -> 5
  | Mdl_deep_ast.Deep_string ("uint8" | "uint(8)") -> 8
  | Mdl_deep_ast.Deep_string ("int16" | "int(16)") -> 4
  | Mdl_deep_ast.Deep_string ("uint16" | "uint(16)") -> 7
  | Mdl_deep_ast.Deep_string ("int32" | "int(32)") -> 3
  | Mdl_deep_ast.Deep_string ("uint32" | "uint(32)") -> 6
  | Mdl_deep_ast.Deep_string "boolean" -> 9
  | Mdl_deep_ast.Deep_string s when
      String.length s >= 7 &&
      String.sub s 0 7 = "Inherit" -> -1
  | Mdl_deep_ast.Deep_string s ->
    warning
      (Printf.sprintf
         "out data type %S is not supported, double is used instead." s);
    1
  |(Deep_matrix _ | Deep_vector _ | Deep_bindings _ | Deep_ident _
  | Deep_int _ | Deep_float _ | Deep_bool _) -> assert false
;;

let scicos_out_data_type_value dv =
  Instructions.Ss (string_of_int (scicos_out_data_type dv))
;;

let concat_instruction_lists = Concat_list.clist_of_lists
;;

(** {6 Block generators} *)

let set_block_geometry block_id (nin, nout) (x, y) =
  let m = Configuration.get_block_geometry_magnification () in
  [
    Set_block_nin (block_id, nin);
    Set_block_nout (block_id, nout);
    Set_block_flip (block_id, false);
    Set_block_origin (
      block_id,
      {
        sp_x = float_of_int (m * x);
        sp_y = float_of_int (m * y);
      }
    );
  ]
;;

let genr_add_block =
  Mdl_translation.add_block Mdl_translation.genr_table
;;

let genr_add_dummy_block =
  Mdl_translation.add_dummy_block Mdl_translation.genr_table
;;

let add_block_body scsm_id block_id block_name block_body nports orig =
  let add_instruction = genr_add_block scsm_id block_id block_name in
  block_body @
  set_block_geometry block_id nports orig @
  [ add_instruction; ]
;;

let add_block_body_in_scsm0 =
  add_block_body Genr_utils.scsm0 Genr_utils.blk0
;;

let scicos_out_bool = function
  | true -> 1
  | false -> 0
;;

let scicos_out_bool_value bv =
  Ss (string_of_int (scicos_out_bool bv))
;;

let scicos_out_int_value i = Ss (string_of_int i);;
let scicos_out_float_value f = Ss (string_of_float f);;
let scicos_out_string_value s = Ss (Printf.sprintf "\"%s\"" s);;

let get_block_tag block_name =
  Mdl_translation.get_block_tag
    Mdl_translation.genr_table block_name
;;

let add_link scsm_id src_name src_port dst_name dst_port points =
  let src_tag = get_block_tag src_name
  and dst_tag = get_block_tag dst_name in
  Add_explicit_link (scsm_id,
    Cs (src_tag, {
          Mdl_ast.connector_block = src_name;
          connector_port = Mdl_ast.Port_number src_port;
        }
    ),
    Cd (dst_tag, {
          connector_block = dst_name;
          connector_port = Port_number dst_port;
        }
    ),
    points
  )
;;

let add_link_in_scsm0 = add_link Genr_utils.scsm0
;;

let add_event_link scsm_id src_name src_port dst_name dst_port points =
  let src_tag = get_block_tag src_name
  and dst_tag = get_block_tag dst_name in
  Add_event_link (scsm_id,
    Cs (src_tag, {
          Mdl_ast.connector_block = src_name;
          connector_port = Mdl_ast.Port_number src_port;
        }
    ),
    Cd (dst_tag, {
          connector_block = dst_name;
          connector_port = Port_number dst_port;
        }
    ),
    points
  )
;;

let add_event_link_in_scsm0 = add_event_link Genr_utils.scsm0
;;

(** {6 Ubiquitous identificators value retrieving functions} *)

let get_zero_crossing_value genr_info =
  let zero_cross =
    try raw_get_argument_value_bool genr_info "ZeroCross" with
    | Not_found ->
      warning_with_info genr_info
        "ZeroCross was not found in the block arguments,\
       \n   using default (no zero crossing)";
      false in
  scicos_out_bool_value zero_cross
;;

let get_out_data_type_value genr_info =
  let out_data_type_dv =
    try raw_get_argument_value genr_info "OutDataTypeStr" with
    | Not_found ->
      try raw_get_argument_value genr_info "OutDataTypeStr" with
      | Not_found ->
        warning_with_info genr_info
          "OutDataTypeStr was not found in the block arguments,\
         \n    using default (\"Inherit\" mode)";
        Mdl_deep_ast.Deep_string "Inherit" in
  scicos_out_data_type_value out_data_type_dv
;;

let string_to_float_value s =
  try
    let _ = float_of_string s in Ss s with
  | Failure "float_of_string" -> Instructions.Sv s
;;

let get_sample_time_value genr_info =
  let sample_time =
    try raw_get_argument_value_string genr_info "SampleTime" with
    | Not_found ->
      try raw_get_argument_value_string genr_info "tsamp" with
      | Not_found ->
        warning_with_info genr_info
          "SampleTime nor tsamp was found in the block arguments,\
         \n    using default (\"Inherit\" mode)";
        "-1" in
  string_to_float_value sample_time
;;

let get_saturation_value genr_info =
  let saturation =
    try raw_get_argument_value_bool genr_info "SaturateOnIntegerOverflow" with
    | Not_found ->
      warning_with_info genr_info
        "SaturateOnIntegerOverflow was not found in the block arguments,\
       \n    using default (no saturation)";
      false in
  scicos_out_bool_value saturation
;;

(** Translation of mdl blocks that are just aliases for scicos blocks *)

open Mdl_basics_explicit_ast;;
open Mdl_block_types;;

let scicos_block_type_for = function
  | Explicit_block_type Abs -> Sbt "ABS_VALUEi"
  | Explicit_block_type Backlash -> Sbt "BACKLASH"
  | Explicit_block_type BusCreator -> Sbt "MUX"
  | Explicit_block_type Clock -> Sbt "TIME_f"
  | Explicit_block_type Constant -> Sbt "CONST_m"
  | Explicit_block_type DataTypeConversion -> Sbt "CONVERT"
  | Explicit_block_type Delay -> Sbt "DELAY_f"
  | Explicit_block_type Demux -> Sbt "DEMUX"
  | Explicit_block_type Derivative -> Sbt "DERIV"
  | Explicit_block_type DigitalClock -> Sbt "TIME_f"
  | Explicit_block_type DiscretePulseGenerator -> Sbt "PULSE_SD"
  | Explicit_block_type DiscreteFilter
  | Explicit_block_type DiscreteTransferFcn
  | Explicit_block_type DiscreteZeroPole -> Sbt "DLR"
  | Explicit_block_type DiscreteStateSpace -> Sbt "DLSS"
  | Explicit_block_type Display -> Sbt "AFFICH_m"
  | Explicit_block_type DotProduct -> Sbt "MATMUL"
  | Explicit_block_type Fcn -> Sbt "EXPRESSION"
  | Explicit_block_type From -> Sbt "FROM"
  | Explicit_block_type FromWorkspace -> Sbt "FROMWS_c"
  | Explicit_block_type Gain -> Sbt "GAINBLK"
  | Explicit_block_type Goto -> Sbt "GOTO"
  | Explicit_block_type GotoTagVisibility -> Sbt "GotoTagVisibility"
  | Explicit_block_type Ground -> Sbt "Ground_g"
  | Explicit_block_type Inport -> Sbt "IN_f"
  | Explicit_block_type InportShadow -> assert false
  | Explicit_block_type Integrator -> Sbt "INTEGRAL_m"
  | Explicit_block_type Logic -> Sbt "LOGICAL_OP"
  | Explicit_block_type Lookup -> Sbt "LOOKUP_c"
  | Explicit_block_type Lookup2D -> Sbt "LOOKUP2D"
  | Explicit_block_type Math -> Sbt "EXPBLK_m"
  | Explicit_block_type Merge -> Sbt "NRMSOM_f"
  | Explicit_block_type MinMax -> Sbt "MAXMIN"
  | Explicit_block_type MultiPortSwitch -> Sbt "M_SWITCH"
  | Explicit_block_type Mux -> Sbt "MUX"
  | Explicit_block_type Outport -> Sbt "OUT_f"
  | Explicit_block_type Product -> Sbt "PRODUCT"
  | Explicit_block_type Quantizer -> Sbt "QUANT_f"
  | Explicit_block_type RandomNumber
  | Explicit_block_type UniformRandomNumber -> Sbt "RAND_m"
  | Explicit_block_type RateLimiter -> Sbt "RATELIMITER"
  | Explicit_block_type RelationalOperator -> Sbt "RELATIONALOP"
  | Explicit_block_type Relay -> Sbt "HYSTHERESIS"
  | Explicit_block_type Scope -> Sbt "CSCOPE"
  | Explicit_block_type Saturate -> Sbt "SATURATION"
  | Explicit_block_type StateSpace -> assert false
  | Explicit_block_type Selector -> Sbt "EXTRACTOR"
  | Explicit_block_type SignalGenerator -> Sbt "GENSIN_f"
  | Explicit_block_type Signum -> Sbt "SIGNUM"
  | Explicit_block_type Sin -> Sbt "GENSIN_f"
  | Explicit_block_type Step -> Sbt "STEP_FUNC"
  | Explicit_block_type Sum -> Sbt "SUMMATION"
  | Explicit_block_type Switch -> Sbt "SWITCH2_s"
  | Explicit_block_type Stop -> Sbt "END_c"
  | Explicit_block_type Terminator -> Sbt "MUX"
  | Explicit_block_type ToWorkspace -> Sbt "TOWS_c"
  | Explicit_block_type TransferFcn -> Sbt "CLR"
  | Explicit_block_type TransportDelay -> Sbt "TIME_DELAY"
  | Explicit_block_type ElementaryMath -> Sbt "TrigFun"
  | Explicit_block_type Trigonometry -> Sbt "TrigFun"
  | Explicit_block_type UnitDelay -> Sbt "DOLLAR_m"
  | Explicit_block_type ZeroOrderHold -> Sbt "SAMPHOLD_m"
  | Explicit_block_type ZeroPole -> Sbt "CLR"
  | Explicit_block_type (
       ActionPort | Actuator |
       Assertion | Assignment | AsynchronousTaskSpecification |

       Bias |
       BusAssignment | BusSelector | BusToVector |

       CombinatorialLogic | ComplexToMagnitudeAngle | ComplexToRealImag |
       Concatenate |

       DataStoreMemory | DataStoreRead | DataStoreWrite |

       DeadZone | DiscreteFir | DiscreteIntegrator |

       DSPFlip |

       EnablePort |

       ForIterator | FrameConversion | FromFile |

       HitCross |

       If | InitialCondition | Interpolation_n_D |

       LookupNDDirect | Lookup_n_D |

       M_S_Function | MATLABFcn |

       MagnitudeAngleToComplex |
       ManualSwitch |
       Memory | ModelReference |

       PMComponent | PMIOPort |
       PermuteDimensions | Polyval | PreLookup | Probe |

       RateTransition |
       RealImagToComplex | Reference |
       Reshape | Rounding |

       S_Function | SampleTimeMath | Sensor |

       SignalConversion |
       SignalFromWorkspace | SignalSpecification |
       SignalToWorkspace |
       SignalViewerScope |

       Simport_Unknown |

       Squeeze | Sqrt | SubSystem | SwitchCase |

       ToFile |
       TriggerPort |

       UnaryMinus |

       VariableTransportDelay |

       Width | WhileIterator |

       Unbuffer | SecondOrderIntegrator | FunctionCallSplit |
       ForEach | DataTypeDuplicate | ArithShift | Find | FunctionCallFeedbackLatch

      as ty) ->
    fatal_error
      (Printf.sprintf "Mdl block %s has no Scicos counterpart yet"
         (Mdl_block_types_print.string_of_block_type ty))
  | Explicit_block_source_type "Algebraic Constraint" -> Sbt "CONSTRAINT_c"
  | Explicit_block_source_type "CelsiusToFahrenheit" -> Sbt "EXPRESSION"

  | Explicit_block_source_type "Band-Limited White Noise." -> Sbt "RAND_m"

  | Explicit_block_source_type "Checks_DGap" -> Sbt "Checks_DGap"
  | Explicit_block_source_type "Checks_DMin" -> Sbt "Checks_DMin"
  | Explicit_block_source_type "Checks_DMax" -> Sbt "Checks_DMax"
  | Explicit_block_source_type "Checks_DRange" -> Sbt "Checks_DRange"
  | Explicit_block_source_type "Checks_Gradient" -> Sbt "Checks_Gradient"
  | Explicit_block_source_type "Checks_Resolution" -> Sbt "Checks_Resolution"
  | Explicit_block_source_type "Checks_SGap" -> Sbt "Checks_SGap"
  | Explicit_block_source_type "Checks_SMin" -> Sbt "Checks_SMin"
  | Explicit_block_source_type "Checks_SMax" -> Sbt "Checks_SMax"
  | Explicit_block_source_type "Checks_SRange" -> Sbt "Checks_SRange"

  | Explicit_block_source_type "Compare To Constant" -> Sbt "RELATIONALOP"
  | Explicit_block_source_type "Compare To Zero" -> Sbt "RELATIONALOP"
  | Explicit_block_source_type "DFlipFlop" -> Sbt "DFLIPFLOP"
  | Explicit_block_source_type "DLatch" -> Sbt "DLATCH"
  | Explicit_block_source_type "Dot Product" -> Sbt  "MATMUL"
  | Explicit_block_source_type "FahrenheitToCelsius" -> Sbt "EXPRESSION"
  | Explicit_block_source_type "JKFlipFlop" -> Sbt "JKFLIPFLOP"
  | Explicit_block_source_type "Manual Switch" -> Sbt "TKSWITCH"
  | Explicit_block_source_type "Ramp" -> Sbt "RAMP"
  | Explicit_block_source_type "Repeating table"
  | Explicit_block_source_type "Repeating Sequence Interpolated" ->
    Sbt "CURVE_c"
  | Explicit_block_source_type "Split" -> Sbt "SPLIT_f"
  | Explicit_block_source_type "SRFlipFlop" -> Sbt "SRFLIPFLOP"
  | Explicit_block_source_type "Transpose" -> Sbt "MATTRAN"
  | Explicit_block_source_type "XY scope." -> Sbt "CSCOPXY"

  | Explicit_block_source_type ty ->
    if ty = Mdl_translation.not_yet_translated_block_name then
      Sbt Mdl_translation.not_yet_translated_block_name else
    Say.fatal_error
      (Printf.sprintf "Mdl block %s has no Scicos counterpart yet" ty)
;;

type scicos_block_argument = Scicos_arg of string;;

type scicos_block_value =
  | Simulink_arg of string
  | Simulink_arg_aliases of string list
  | Simulink_arg_string of string
  | Simulink_arg_bool of string
  | Simulink_arg_int of string
  | Simulink_arg_float of string
  | Simulink_arg_sample_time
  | Simulink_arg_out_data_type
  | Simulink_arg_zero_crossing
  | Simulink_arg_fun1 of
      (Instructions.scicoslab_value -> scicoslab_value) *
      scicos_block_value
  | Simulink_arg_fun2 of
      (scicoslab_value -> scicoslab_value -> scicoslab_value) *
      scicos_block_value  * scicos_block_value
  | Simulink_arg_fun3 of
      (scicoslab_value -> scicoslab_value -> scicoslab_value ->
       scicoslab_value) *
      scicos_block_value * scicos_block_value * scicos_block_value
  | Simulink_arg_fun of
      (scicoslab_value list -> scicoslab_value) *
      scicos_block_value list
  | Scicos_value of scicoslab_value
;;

type scicos_block_parameter = scicos_block_argument * scicos_block_value
and scicos_block_parameters = scicos_block_parameter list
;;

let get_scicos_block_value genr_info =

  let rec get_block_value = function
    | Simulink_arg arg ->
      Sv (Mdl_translation.scicoslab_string_of_deep_value
            (get_argument_value genr_info arg))
    | Simulink_arg_aliases args ->
      let v =
        let rec loop arg_flag = function
        | [] ->
          if arg_flag then loop false args else
          let args = String.concat ", " args in
          fatal_error_with_info genr_info
            (Printf.sprintf
               "none of %s arguments where found in block."
               args)
        | arg :: args ->
          try
            if arg_flag
            then raw_get_argument_value genr_info arg
            else raw_get_parameter_value genr_info arg
          with
          | Not_found -> loop arg_flag args in
        loop true args in
      Ss (Mdl_translation.scicoslab_string_of_deep_value v)
    | Simulink_arg_string arg ->
      scicos_out_string_value (get_argument_value_string genr_info arg)
    | Simulink_arg_bool arg ->
      scicos_out_bool_value (get_argument_value_bool genr_info arg)
    | Simulink_arg_int arg ->
      scicos_out_int_value (get_argument_value_int genr_info arg)
    | Simulink_arg_float arg ->
      scicos_out_float_value (get_argument_value_float genr_info arg)
    | Simulink_arg_sample_time ->
      get_sample_time_value genr_info
    | Simulink_arg_out_data_type ->
      get_out_data_type_value genr_info
    | Simulink_arg_zero_crossing ->
      get_zero_crossing_value genr_info

    | Simulink_arg_fun1 (get_fun, arg) ->
      get_fun
        (get_block_value arg)
    | Simulink_arg_fun2 (get_fun, arg1, arg2) ->
      get_fun
        (get_block_value arg1) (get_block_value arg2)
    | Simulink_arg_fun3 (get_fun, arg1, arg2, arg3) ->
      get_fun
        (get_block_value arg1) (get_block_value arg2) (get_block_value arg3)
    | Simulink_arg_fun (get_fun, args) ->
      get_fun
        (List.map get_block_value args)

    | Scicos_value s -> s in

  get_block_value
;;

let add_set_block_parameters
    (args : scicos_block_parameters) code block_id genr_info =
  match args with
  | [] -> code
  | arg :: args ->
    let scicos_parameters =
      Ulist1.map
        (fun (Scicos_arg sid, sbv) ->
          let v = get_scicos_block_value genr_info sbv in
          (Si sid, v))
        (arg, args) in

    Set_block_parameters (block_id, scicos_parameters) :: code
;;

let genr_instructions_for mdl_block_type =
  let ty = scicos_block_type_for mdl_block_type in
  fun args code block_id genr_info ->
    Instantiate_block (block_id, ty) ::
    add_set_block_parameters args code block_id genr_info
;;

let genr_instructions_for_scicos_block_type scicos_ty =
  fun args code block_id genr_info ->
      Instantiate_block (block_id, scicos_ty) ::
      add_set_block_parameters args code block_id genr_info
;;

let genr_code_for_scicos_block_type scicos_ty =
  fun args code block_id genr_info ->
    list (Instantiate_block (block_id, scicos_ty) ::
      add_set_block_parameters args code block_id genr_info)
;;

let genr_code_for mdl_block_type =
  let scicos_ty = scicos_block_type_for mdl_block_type in
  genr_code_for_scicos_block_type scicos_ty
;;

(* Translation registering utilities *)
let add_scicos_translation mdl_block_type args code =
  let genr = genr_code_for mdl_block_type args code in
  Genr_block.add_translator mdl_block_type genr
;;

let add_scicos_equivalent block_type =
  add_scicos_translation block_type [] []
;;

let add_scicos_conditional_translation_gen applyer
    mdl_block_type
    get_block_type_and_block_args
    args code =

  let genr block_id genr_info =
    let scicos_block_type, scicos_args =
      applyer get_block_type_and_block_args genr_info args in
    genr_code_for_scicos_block_type
      scicos_block_type scicos_args code block_id genr_info in
  Genr_block.add_translator mdl_block_type genr
;;

let add_scicos_conditional_translation1 =
  let applyer get_block_type_and_block_args genr_info arg =
    get_block_type_and_block_args genr_info
      (get_scicos_block_value genr_info arg) in
  add_scicos_conditional_translation_gen applyer
;;

let add_scicos_conditional_translation2 =
  let applyer get_scicos_block_type_and_block_args genr_info (arg1, arg2) =
    get_scicos_block_type_and_block_args genr_info
      (get_scicos_block_value genr_info arg1)
      (get_scicos_block_value genr_info arg2) in
  add_scicos_conditional_translation_gen applyer
;;

let add_scicos_conditional_translation3 =
  let applyer
    get_scicos_block_type_and_block_args genr_info (arg1, arg2, arg3) =
    get_scicos_block_type_and_block_args genr_info
      (get_scicos_block_value genr_info arg1)
      (get_scicos_block_value genr_info arg2)
      (get_scicos_block_value genr_info arg3) in
  add_scicos_conditional_translation_gen applyer
;;

let add_scicos_conditional_translation =
  let applyer get_scicos_block_type_and_block_args genr_info args =
    get_scicos_block_type_and_block_args genr_info
      (List.map (get_scicos_block_value genr_info) args) in
  add_scicos_conditional_translation_gen applyer
;;

let default_block_port_size = {
  ss_w =
    float_of_int (Configuration.get_block_port_width ());
  ss_h =
    float_of_int (Configuration.get_block_port_height ());
}
;;

let in_port_body block_id i =
  let scicos_parameters =
    (Si "prt", Ss (string_of_int i)), [
    (Si "otsz", Ss "-1");
    (Si "ot", Ss "-1");
  ] in
  [
    Instantiate_block (block_id, Genr_utils.scicos_input_port_type);
    Set_block_parameters (block_id, scicos_parameters);
    Set_block_size (block_id, default_block_port_size);
  ]
;;

let in_port scsm_id block_id block_name i orig =
  let nports = (0, 1) in
  let body = in_port_body block_id i in
  add_block_body scsm_id block_id block_name body nports orig
;;

let in_port_in_scsm0 = in_port Genr_utils.scsm0 Genr_utils.blk0
;;

let in_ports scsm_id blk_ident nin =

  let rec loop in_names accu i =
    if i > nin then in_names, accu else
      let block_name = Printf.sprintf "in%d" i in
      let orig = (0, nin - i) in
      let lst = in_port scsm_id blk_ident block_name i orig in
      loop (block_name :: in_names) (concat accu (list lst)) (i + 1) in

  let in_names, code = loop [] (list []) 1 in
  List.rev in_names, code
;;

let in_ports_in_scm0 = in_ports Genr_utils.scsm0 Genr_utils.blk0;;

let out_port_body block_id i =
  let scicos_parameters = (Si "prt", Ss (string_of_int i)), [] in
  [
    Instantiate_block (block_id, Genr_utils.scicos_output_port_type);
    Set_block_parameters (block_id, scicos_parameters);
    Set_block_size (block_id, default_block_port_size);
  ]
;;

let out_port scsm_id block_id block_name i orig =
  let body = out_port_body block_id i in
  let nports = (1, 0) in
  add_block_body scsm_id block_id block_name body nports orig
;;

let out_port_in_scsm0 = out_port Genr_utils.scsm0 Genr_utils.blk0
;;

let out_ports width scsm_id blk_ident nout =
  let rec loop accu i =
    if i > nout then accu else
      let block_name = Printf.sprintf "out%d" i in
      let orig = (width, nout - i) in
      let lst = out_port scsm_id blk_ident block_name i orig in
      loop (cons_list lst accu) (i + 1) in
  loop (list []) 1
;;

let out_ports_in_scm0 width =
   out_ports width Genr_utils.scsm0 Genr_utils.blk0
;;

let samphold scsm_id block_id block_name out_data_type orig =
  let scicos_parameters = (Si "it", out_data_type), [] in
  Instantiate_block (block_id, Sbt "SAMPHOLD_m") ::
  let nports = (1, 1) in
  set_block_geometry block_id nports orig @ [
    Set_block_parameters (block_id, scicos_parameters);
    genr_add_block scsm_id block_id block_name;
  ]
;;

let samphold_in_scsm0 = samphold Genr_utils.scsm0 Genr_utils.blk0
;;

let sampholds scsm_id block_id out_data_type nhold =

  let rec loop samphold_names accu i =
    if i > nhold then samphold_names, accu else
      let block_name = Printf.sprintf "samphold%d" i in
      let orig = (1, nhold - i) in
      let lst = samphold scsm_id block_id block_name out_data_type orig in
      loop (block_name :: samphold_names) (concat accu (list lst)) (i + 1) in

  let samphold_names, code = loop [] (list []) 1 in
  List.rev samphold_names, code
;;

let sampholds_in_scsm0 = sampholds Genr_utils.scsm0 Genr_utils.blk0
;;

let split scsm_id block_id block_name orig =
  let nports = (1, 3) in
  Instantiate_block (block_id, Sbt "SPLIT_f") ::
  set_block_geometry block_id nports orig @ [
    genr_add_block scsm_id block_id block_name;
  ]
;;

let split_in_scsm0 = split Genr_utils.scsm0 Genr_utils.blk0
;;

let split_event scsm_id block_id block_name orig =
  let nports = (0, 0) in
  Instantiate_block (block_id, Sbt "CLKSPLIT_f") ::
  set_block_geometry block_id nports orig @ [
    genr_add_block scsm_id block_id block_name;
  ]
;;

let split_event_in_scsm0 = split_event Genr_utils.scsm0 Genr_utils.blk0
;;

let sample_clock scsm_id block_id block_name sample_time orig =
  let scicos_parameters =
    (Si "frequ", sample_time), [
    (Si "offset", Ss "0");
  ] in
  let nports = (0, 0) in
  Instantiate_block (block_id, Sbt "SampleCLK") ::
  set_block_geometry block_id nports orig @ [
    Set_block_parameters (block_id, scicos_parameters);
    genr_add_block scsm_id block_id block_name;
  ]
;;

let sample_clock_in_scsm0 = sample_clock Genr_utils.scsm0 Genr_utils.blk0
;;

let time_f scsm_id block_id block_name orig =
  let nports = (0, 1) in
  Instantiate_block (block_id, Sbt "TIME_f") ::
  set_block_geometry block_id nports orig @ [
    genr_add_block scsm_id block_id block_name;
  ]
;;

let time_f_in_scsm0 = time_f Genr_utils.scsm0 Genr_utils.blk0
;;

let virtual_clk0 scsm_id block_id block_name orig =
  let nports = (0, 0) in
  Instantiate_block (block_id, Sbt "VirtualCLK0") ::
  set_block_geometry block_id nports orig @ [
    genr_add_block scsm_id block_id block_name;
  ]
;;

let virtual_clk0_in_scsm0 = virtual_clk0 Genr_utils.scsm0 Genr_utils.blk0
;;

let relational_op scsm_id block_id block_name op zcr out_data_type orig =
  let nports = (2, 1) in
  let scicos_parameters =
    (Si "rule", op), [
    (Si "zcr", zcr);
    (Si "Datatype", out_data_type);
  ] in
  Instantiate_block (block_id, Sbt "RELATIONALOP") ::
  set_block_geometry block_id nports orig @ [
    Set_block_parameters (block_id, scicos_parameters);
    genr_add_block scsm_id block_id block_name;
  ]
;;

let relational_op_in_scsm0 =
  relational_op Genr_utils.scsm0 Genr_utils.blk0
;;

let convert scsm_id block_id block_name out_data_type saturation orig =
  let nports = (1, 1) in
  let sbt = scicos_block_type_for (Explicit_block_type DataTypeConversion) in
  let scicos_parameters =
    (Si "it", Ss "-1"), [
    (Si "ot", out_data_type);
    (Si "np", saturation);
  ] in
  Instantiate_block (block_id, sbt) ::
  set_block_geometry block_id nports orig @ [
    Set_block_parameters (block_id, scicos_parameters);
    genr_add_block scsm_id block_id block_name;
  ]
;;

let convert_in_scsm0 = convert Genr_utils.scsm0 Genr_utils.blk0
;;

let super_block_in scsm_id block_id body =
  let prelude = [
    Instantiate_super_block block_id;
    Instantiate_diagram scsm_id;
  ] in

  let postlude = [
    Fill_super_block (block_id, scsm_id);
  ] in

  concat
    (concat_instruction_lists (prelude :: body))
    (list postlude)
;;

let super_block_in_scsm0 = super_block_in Genr_utils.scsm0
;;

let new_super_block () =
  let scsm_id = Mdl_translation.new_genr_diagram_ident () in
  let block_id = Mdl_translation.new_genr_block_ident () in
  scsm_id, block_id
;;


let get_value_string = get_argument_value_string;;
let get_value_bool = get_argument_value_bool;;
let get_value_int = get_argument_value_int;;
let get_value_int_vector = get_argument_value_int_vector;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
