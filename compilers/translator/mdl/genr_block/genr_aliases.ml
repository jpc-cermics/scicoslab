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

open Genr_utilities;;
open Instructions;;

(** A List.replicate function. *)
let list_replicate n x =

  let rec loop accu = function
    | 0 -> accu
    | n -> loop (x :: accu) (n - 1) in

  if n < 0 then invalid_arg (
    Printf.sprintf "list_replicate: negative argument %d" n) else
  loop [] n
;;

let simulink_block_source_type ty =
  Mdl_basics_explicit_ast.Explicit_block_source_type ty
;;

let simulink_block_type ty =
  Mdl_basics_explicit_ast.Explicit_block_type ty
;;

let scicos_block_type ty =
  Instructions.Sbt ty
;;

(** Definition of block translators *)

(** Registering translators *)

open Mdl_block_types;;

(** Simulink blocks for checking assertions, blocks [Checks_*]. *)
List.iter
  (fun ty ->
   Genr_utilities.add_scicos_equivalent (simulink_block_source_type ty))
  [
    "Checks_DGap";
    "Checks_DMin";
    "Checks_DMax";
    "Checks_DRange";
    "Checks_Gradient";
    "Checks_Resolution";
    "Checks_SGap";
    "Checks_SMin";
    "Checks_SMax";
    "Checks_SRange";
  ]
;;

(** Simulink block [Clock] *)
add_scicos_equivalent (simulink_block_type Mdl_block_types.Clock)
;;

(** Simulink block [Constant] *)
Genr_utilities.add_scicos_translation
  (simulink_block_type Mdl_block_types.Constant)
  [
    (Scicos_arg "C", Simulink_arg "Value");
  ]
  []
;;

(** Simulink block [Demux] *)
add_scicos_translation
  (simulink_block_type Mdl_block_types.Demux)
  [
    (Scicos_arg "out", Simulink_arg "Outputs");
  ]
  []
;;

(** Simulink block [Derivative] *)
add_scicos_equivalent (simulink_block_type Derivative)
;;

(** Simulink block [DFlipFlop] *)
add_scicos_equivalent (simulink_block_source_type "DFlipFlop")
;;

(** Simulink block [Display] *)
let get_scicos_block_type_and_block_args
  _genr_info format floating_value decimation_value =

  let scicos_block_type =
    scicos_block_type_for (simulink_block_type Display) in

  begin match floating_value with
  | Ss "0" | Sv "0" -> ()
  | Ss floating | Sv floating ->
    Say.warning (Printf.sprintf
      "Display block translation: unsupported floating %S" floating)
  end;

  begin match decimation_value with
  | Ss "1" | Sv "1" -> ()
  | Ss decimation | Sv decimation ->
    Say.warning (Printf.sprintf
      "Display block translation: unsupported decimation %S" decimation)
  end;

  let add_nt_nd args =
    match format with
    | Ss "long" | Sv "long" ->
      (Scicos_arg "nt", Scicos_value (Ss "12")) ::
      (Scicos_arg "nd", Scicos_value (Ss "5")) :: args
    | Ss "short" | Sv "short" ->
      (Scicos_arg "nt", Scicos_value (Ss "6")) ::
      (Scicos_arg "nd", Scicos_value (Ss "3")) :: args
    | Ss format | Sv format ->
     Say.warning (Printf.sprintf
       "Display block translation: unsupported format %S" format);
     (Scicos_arg "nt", Scicos_value (Ss "12")) ::
     (Scicos_arg "nd", Scicos_value (Ss "5")) :: args in

  let scicos_block_args =
    (Scicos_arg "in", Scicos_value (Sv "[-1, -2]")) ::
    (Scicos_arg "font", Scicos_value (Ss "1")) ::
    (Scicos_arg "fontsize", Scicos_value (Ss "1")) ::
    (Scicos_arg "colr", Scicos_value (Ss "1")) ::
    add_nt_nd [ (Scicos_arg "herit", Scicos_value (Ss "1")); ] in

  scicos_block_type, scicos_block_args in

add_scicos_conditional_translation3
  (simulink_block_type Display)
  get_scicos_block_type_and_block_args
  (Simulink_arg "Format",
   Simulink_arg "Floating",
   Simulink_arg "Decimation")
  []
;;

(** Simulink block [DLatch] *)
add_scicos_equivalent (simulink_block_source_type "DLatch")
;;


(** Simulink block [From] *)
add_scicos_translation
  (simulink_block_type From)
  [
    (Scicos_arg "tag", Simulink_arg_string "GotoTag");
    (Scicos_arg "BS", Scicos_value (Ss "1"));
  ]
  []
;;

(** Simulink block [Gain] *)
let get_gain =
  let diag_flag = "Element-wise" in
  let diag_flag_len = String.length diag_flag in
  fun gv mulv ->
  match gv, mulv with
  | (Ss g | Sv g), (Ss mul | Sv mul) ->
  (*Say.debug "*** mul is %S\n" mul;*)
    if String.length mul >= diag_flag_len &&
       String.sub mul 0 diag_flag_len = diag_flag
    then Ss (Printf.sprintf "diag(%s)" g)
    else gv in

add_scicos_translation
  (simulink_block_type Gain)
  [
    (Scicos_arg "gain",
     Simulink_arg_fun2 (
       get_gain,
       Simulink_arg "Gain",
       Simulink_arg "Multiplication"));
    (Scicos_arg "over", Simulink_arg_bool "SaturateOnIntegerOverflow");
  ]
  []
;;

(** Simulink block [Goto] *)
let get_visibility vv =
  let vty =
    match vv with
    | Ss "local" | Sv "local" -> 1
    | Ss "scoped" | Sv "scoped" -> 2
    | Ss "global" | Sv "global" -> 3
    | Ss s | Sv s ->
      Say.warning (Printf.sprintf
        "Goto block translation: unexpected visibility %s\n\
         Choosing local as visibility tag" s);
      1 in
  Ss (string_of_int vty) in

add_scicos_translation
  (simulink_block_type Goto)
  [
    (Scicos_arg "tag", Simulink_arg_string "GotoTag");
    (Scicos_arg "tagvis",
     Simulink_arg_fun1 (
       get_visibility, Simulink_arg "TagVisibility"));
    (Scicos_arg "BS", Scicos_value (Ss "1"));
  ]
  []
;;

(** Simulink block [GotoTagVisibility] *)
add_scicos_translation
  (simulink_block_type GotoTagVisibility)
  [
    (Scicos_arg "tag", Simulink_arg_string "GotoTag");
  ]
  []
;;

(** Simulink block [Ground] *)
add_scicos_equivalent (simulink_block_type Ground)
;;

(** Simulink block [Inport] *)
add_scicos_translation
  (simulink_block_type Inport)
  [
    (Scicos_arg "prt", Simulink_arg "Port");
    (Scicos_arg "otsz", Simulink_arg "PortDimensions");
    (Scicos_arg "ot", Simulink_arg_out_data_type);
  ]
  []
;;

(** Simulink block [JKFlipFlop] *)
add_scicos_translation
  (simulink_block_source_type "JKFlipFlop")
  [
    (Scicos_arg "init", Simulink_arg "initial_condition");
  ]
  []
;;

(** Simulink block [Manual_switch] *)
let get_sw = function
  | Ss sw | Sv sw ->
    Sv (Printf.sprintf "%s + 1" sw) in

add_scicos_translation
  (simulink_block_source_type "Manual Switch")
  [
    (Scicos_arg "sw",
     Simulink_arg_fun1 (get_sw, Simulink_arg "sw"));
    (Scicos_arg "act",
     Simulink_arg "action");
(* Fixme:
   Field varsize is not there on all mdl models.
   (Scicos_arg "varsize", Simulink_arg_bool "varsize"); *)
  ]
  []
;;

(** Simulink block [Mux] *)
add_scicos_translation
  (simulink_block_type Mdl_block_types.Mux)
  [
    (Scicos_arg "in", Simulink_arg "Inputs");
  ]
  []
;;

(** Simulink block [Outport] *)
add_scicos_translation
  (simulink_block_type Outport)
  [
    (Scicos_arg "prt", Simulink_arg "Port");
  ]
  []
;;

(** Simulink block [Product] *)
let get_sign_string accu =
  Printf.sprintf "[ %s ]" (String.concat ", " accu)
;;

let get_sign inputs =

  let ib = Scanf.Scanning.from_string inputs in

  if Scanf.Scanning.end_of_input ib then
    Say.fatal_error "Block Product with empty Inputs argument" else

  let rec loop accu =
    if Scanf.Scanning.end_of_input ib then List.rev accu else
    Scanf.bscanf ib "%c" (function
    | '*' -> loop ("+1" :: accu)
    | '/' -> loop ("-1" :: accu)
    | c ->
      Say.warning (Printf.sprintf
        "Product block translation: unexpected character \
         %C in Inputs argument"
        c);
      loop accu) in

  Scanf.bscanf ib "%0c" (function
  | '*' | '/' -> get_sign_string (loop [])
  | '0' .. '9' ->
    Scanf.bscanf ib "%d" (function n ->
      get_sign_string (list_replicate n "+1")
    )
  | _ -> get_sign_string [ inputs; ]
  ) in

let get_scicos_block_type_and_block_args _genr_info inputs_v ty_v =
  begin match ty_v with
  | Ss "1" | Sv "-1" -> ()
  | Ss _ | Sv _ ->
    Say.warning "Block Product only works for doubles, using doubles"
  end;

  match inputs_v with
  | Ss "/" | Sv "/" ->
    Say.warning
      "Block Product with only one \"/\" argument, using scicos \
       block INVBLK";
    Sbt "INVBLK", [ ]
  | Ss inputs | Sv inputs ->
    scicos_block_type_for (simulink_block_type Product),
    [ (Scicos_arg "sgn",
       Scicos_value (Ss (get_sign inputs)));
      (*
         (Scicos_arg "satur", Simulink_arg_bool "SaturateOnIntegerOverflow");
      *)
    ] in

add_scicos_conditional_translation2
  (simulink_block_type Product)
  get_scicos_block_type_and_block_args (
    Simulink_arg "Inputs",
    Simulink_arg_out_data_type
  )
  []
;;

(** Simulink block [Ramp] *)
add_scicos_translation
  (simulink_block_source_type "Ramp")
  [
    (Scicos_arg "slope", Simulink_arg "slope");
    (Scicos_arg "stt", Simulink_arg "start");
    (Scicos_arg "iout", Simulink_arg "X0");
  ]
  []
;;

(** Fake Simulink block [Split] *)
add_scicos_equivalent (simulink_block_source_type "Split")
;;

(** Simulink block [SRFlipFlop] *)
add_scicos_translation
  (simulink_block_source_type "SRFlipFlop")
  [
    (Scicos_arg "init", Simulink_arg "initial_condition");
  ]
  []
;;

let is_empty s =
  let ib = Scanf.Scanning.from_string s in
  Scanf.Scanning.end_of_input ib ||
  let k _ _ = false in
  Scanf.kscanf ib k " [ ] " true
;;

(** Simulink block [StateSpace] *)
let get_scicos_block_type_and_block_args _genr_info a =
  match a with
  | Ss a | Sv a when is_empty a ->
    Sbt "GAINBLK",
    [
      (Scicos_arg "gain", Simulink_arg "D");
      (Scicos_arg "over", Scicos_value (Ss "0"));
    ]
  | Ss _ | Sv _ ->
    Sbt "CLSS",
    [
      (Scicos_arg "A", Simulink_arg "A");
      (Scicos_arg "B", Simulink_arg "B");
      (Scicos_arg "C", Simulink_arg "C");
      (Scicos_arg "D", Simulink_arg "D");
      (Scicos_arg "x0", Simulink_arg "X0");
    ] in

add_scicos_conditional_translation1
  (simulink_block_type StateSpace)
  get_scicos_block_type_and_block_args (Simulink_arg "A")
  []
;;

(** Simulink block [Step] *)
add_scicos_translation
  (simulink_block_type Step)
  [
    (Scicos_arg "tim", Simulink_arg "Time");
    (Scicos_arg "be", Simulink_arg "Before");
    (Scicos_arg "af", Simulink_arg "After");
  ]
  []
;;

(** Simulink block [Sum] *)
let get_sign_value inputs =
  match inputs with
  | Ss inputs | Sv inputs ->
    let ib = Scanf.Scanning.from_string inputs in
    let rec loop accu =
      if Scanf.Scanning.end_of_input ib then List.rev accu else
      Scanf.bscanf ib "%c" (function
      | '+' -> loop ("+1" :: accu)
      | '-' -> loop ("-1" :: accu)
      | _ -> loop accu) in
    Ss (get_sign_string (loop [])) in

add_scicos_translation
  (simulink_block_type Sum)
  [
    (Scicos_arg "Datatype", Simulink_arg_out_data_type);
    (Scicos_arg "sgn",
     Simulink_arg_fun1 (
       get_sign_value,
       Simulink_arg "Inputs")
    );
    (Scicos_arg "satur", Simulink_arg_bool "SaturateOnIntegerOverflow");
  ]
  []
;;

(** Simulink block [Terminator] *)
add_scicos_translation
  (simulink_block_type Mdl_block_types.Terminator)
  [
    (Scicos_arg "in", Scicos_value (Ss "1"));
  ]
  []
;;

(** Simulink block [TransferFcn] *)
let get_component n =
  match n with
  | Ss n | Sv n ->
    Sv (Printf.sprintf "poly (mtlb_fliplr (%s), \"s\", \"coeff\")" n) in

add_scicos_translation
  (simulink_block_type Mdl_block_types.TransferFcn)
  [
    (Scicos_arg "num",
     Simulink_arg_fun1 (
       get_component,
       Simulink_arg "Numerator"));
    (Scicos_arg "den",
     Simulink_arg_fun1 (
       get_component,
       Simulink_arg "Denominator"));
  ]
  []
;;

(** Simulink block [TransportDelay] *)
add_scicos_translation
  (simulink_block_type Mdl_block_types.TransportDelay)
  [
    (Scicos_arg "T", Simulink_arg "DelayTime");
    (Scicos_arg "init",
     Simulink_arg_aliases [ "InitialOutput"; "InitialInput"; ]);
    (Scicos_arg "N", Simulink_arg "BufferSize");
  ]
  []
;;

(** Simulink block [ZeroPole]
    num = gain * poly (zeros, z, root)
    poly (num, s, coeff).
*)
let get_num gain zeros =
  match gain, zeros with
  | (Ss gain | Sv gain), (Ss zeros | Sv zeros) ->
    Sv (Printf.sprintf "%s * poly (%s, \"s\", \"root\")" gain zeros) in

let get_den poles =
  match poles with
  | Ss poles | Sv poles ->
    Sv (Printf.sprintf "poly(%s, \"s\", \"root\")" poles) in

add_scicos_translation
  (simulink_block_type Mdl_block_types.ZeroPole)
  [
    (Scicos_arg "num",
     Simulink_arg_fun2 (
       get_num,
       Simulink_arg "Gain",
       Simulink_arg "Zeros"));
    (Scicos_arg "den",
     Simulink_arg_fun1 (
       get_den,
       Simulink_arg "Poles"));
  ]
  []
;;

(** Simulink block [Relay] *)
add_scicos_translation
  (simulink_block_type Mdl_block_types.Relay)
  [
    (Scicos_arg "high_lim", Simulink_arg "OnSwitchValue");
    (Scicos_arg "low_lim", Simulink_arg "OffSwitchValue");
    (Scicos_arg "out_high", Simulink_arg "OnOutputValue");
    (Scicos_arg "out_low", Simulink_arg "OffOutputValue");
    (Scicos_arg "nzz", Simulink_arg_bool "ZeroCross");
  ]
  []
;;

(** Simulink block [RateLimiter] *)
add_scicos_translation
  (simulink_block_type Mdl_block_types.RateLimiter)
  [
    (Scicos_arg "maxp", Simulink_arg "RisingSlewLimit");
    (Scicos_arg "minp", Simulink_arg "FallingSlewLimit");
  ]
  []
;;

(** Simulink block [Algebraic Constraint] *)
add_scicos_translation
  (simulink_block_source_type "Algebraic Constraint")
  [
    (Scicos_arg "x0", Simulink_arg "z0");
  ]
  []
;;

(** Simulink block [BusCreator] *)
let get_scicos_block_type_and_block_args _genr_info nin =
  Say.warning (Printf.sprintf
    "BusCreator not supported yet: using Mux block instead.");
  let scicos_block_type =
    scicos_block_type_for (simulink_block_type BusCreator) in
  let scicos_block_args =
    [ Scicos_arg "in", Scicos_value nin ] in

  scicos_block_type, scicos_block_args in

add_scicos_conditional_translation1
  (simulink_block_type Mdl_block_types.BusCreator)
  get_scicos_block_type_and_block_args (Simulink_arg "Inputs")
  []
;;



(** Simulink block [Transpose] *)
add_scicos_translation
  (simulink_block_source_type "Transpose")
  [
    (Scicos_arg "typ", Scicos_value (Ss "1"));
    (Scicos_arg "rule", Scicos_value (Ss "1"));
  ]
  []
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
