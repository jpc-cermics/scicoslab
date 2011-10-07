(***********************************************************************)
(*                                                                     *)
(*                        SciCos compiler                              *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2011 INRIA                                               *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id$ *)

open Genr_utilities;;
open Mdl_basics_explicit_ast;;
open Instructions;;

(** A List.replicate function. *)
let list_replicate n x =

  let rec loop accu = function
  | 0 -> accu
  | n -> loop (x :: accu) (n - 1) in

  if n < 0 then
    invalid_arg (Printf.sprintf "list_replicate: negative argument %d" n) else
  loop [] n
;;

let add_scicos_translation =
  Genr_utilities.add_scicos_translation
;;

let add_scicos_equivalent =
  Genr_utilities.add_scicos_equivalent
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

(** Simulink block [Clock] *)
add_scicos_equivalent (simulink_block_type Mdl_block_types.Clock)
;;

(** Simulink block [Constant] *)
add_scicos_translation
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

(** Simulink block [DLatch] *)
add_scicos_equivalent (simulink_block_source_type "DLatch")
;;

(** Simulink block [From] *)
add_scicos_translation
  (simulink_block_type From)
  [
    (Scicos_arg "tag", Simulink_arg "GotoTag");
    (Scicos_arg "BS", Scicos_value "1");
  ]
  []
;;

(** Simulink block [GotoTagVisibility] *)

add_scicos_translation
  (simulink_block_type GotoTagVisibility)
  [
    (Scicos_arg "tag", Simulink_arg "GotoTag");
  ]
  []
;;

(** Simulink block [Goto] *)

let get_visibility = function
  | [ "local" ] -> "1"
  | [ "scoped" ] -> "2"
  | [ "global" ] -> "3"
  | [ s ] ->
    Say.warning (Printf.sprintf
      "Goto block translation: unexpected visibility %s\n\
       Choosing local as visibility tag" s);
    "1"
  | _ -> assert false in

add_scicos_translation
  (simulink_block_type Goto)
  [
    (Scicos_arg "tag", Simulink_arg "GotoTag");
    (Scicos_arg "tagvis",
      Simulink_arg_fun ([
       Simulink_arg "TagVisibility";
      ], get_visibility)
    );
    (Scicos_arg "BS", Scicos_value "1");
  ]
  []
;;

(** Simulink block [Gain] *)
let get_gain = function
  | [ g; mul; ] ->
    let diag_flag = "Element-wise" in
    let l = String.length diag_flag in
(*Say.debug "*** mul is %S\n" mul;*)
    if String.length mul >= l &&
       String.sub mul 0 l = diag_flag
    then Printf.sprintf "diag (%s)" g
    else g
 | [] | _ :: _ -> assert false in

add_scicos_translation
  (simulink_block_type Gain)
  [
    (Scicos_arg "gain",
     Simulink_arg_fun ([
       Simulink_arg "Gain";
       Simulink_arg "Multiplication";
     ], get_gain)
    );
    (Scicos_arg "over", Simulink_arg_bool "SaturateOnIntegerOverflow");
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
    (Scicos_arg "otsz", Scicos_value "-1");
    (Scicos_arg "ot", Scicos_value "-1");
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

let get_scicos_block_type_and_block_args = function
  | [ inputs; ty; ] ->
    if ty <> "1" || ty <> "-1" then
      Say.warning "Block Product only works for doubles, using doubles";

    if inputs = "/" then begin
      Say.warning
        "Block Product with only one \"/\" argument, using scicos \
         block INVBLK";

      Sbt "INVBLK", [ ]
    end else
      scicos_block_type_for (simulink_block_type Product),
      [ (Scicos_arg "sgn",
         Scicos_value (get_sign inputs));
        (*
           (Scicos_arg "satur", Simulink_arg_bool "SaturateOnIntegerOverflow");
        *)
      ]
  | _ -> assert false in

add_conditional_translation
  (simulink_block_type Product)
  get_scicos_block_type_and_block_args [
     Simulink_arg "Inputs";
     Simulink_arg_out_data_type;
  ]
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
let get_scicos_block_type_and_block_args = function
  | [ a; ] ->
    if is_empty a
    then
      Sbt "GAINBLK",
      [
        Scicos_arg "gain", Simulink_arg "D";
        Scicos_arg "over", Scicos_value "0";
      ]
    else
      Sbt "CLSS",
      [
        (Scicos_arg "A", Simulink_arg "A");
        (Scicos_arg "B", Simulink_arg "B");
        (Scicos_arg "C", Simulink_arg "C");
        (Scicos_arg "D", Simulink_arg "D");
        (Scicos_arg "x0", Simulink_arg "X0");
      ]
  | _ -> assert false in

add_conditional_translation
  (simulink_block_type StateSpace)
  get_scicos_block_type_and_block_args [
     Simulink_arg "A";
  ]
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
let get_sign = function
  | [ inputs; ] ->
    let ib = Scanf.Scanning.from_string inputs in
    let rec loop accu =
      if Scanf.Scanning.end_of_input ib then List.rev accu else
      Scanf.bscanf ib "%c" (function
      | '+' -> loop ("+1" :: accu)
      | '-' -> loop ("-1" :: accu)
      | _ -> loop accu) in
    get_sign_string (loop [])
  | _ -> assert false in

add_scicos_translation
  (simulink_block_type Sum)
  [
    (Scicos_arg "Datatype", Simulink_arg_out_data_type);
    (Scicos_arg "sgn",
     Simulink_arg_fun ([
       Simulink_arg "Inputs";
     ], get_sign)
    );
    (Scicos_arg "satur", Simulink_arg_bool "SaturateOnIntegerOverflow");
  ]
  []
;;

(** Simulink block [Terminator] *)
add_scicos_translation
  (simulink_block_type Mdl_block_types.Terminator)
  [
    (Scicos_arg "in", Scicos_value "1");
  ]
  []
;;


(** Simulink block [ZeroPole] *)
let get_num = function
  | [ gain; zeros; ] ->
    let num =
      Printf.sprintf "%s * poly (%s, \"z\", \"root\")" gain zeros in
    Printf.sprintf "poly (%s, \"s\", \"coeff\")" num
  | _ -> assert false in

let get_den = function
  | [ poles; ] ->
    let den =
      Printf.sprintf "poly (%s, \"z\", \"root\")" poles in
    Printf.sprintf "poly (%s, \"s\", \"coeff\")" den
  | _ -> assert false in

add_scicos_translation
  (simulink_block_type ZeroPole)
  [
    (Scicos_arg "num",
     Simulink_arg_fun ([
       Simulink_arg "Gain";
       Simulink_arg "Zeros";
     ], get_num)
    );
    (Scicos_arg "den",
     Simulink_arg_fun ([
       Simulink_arg "Poles";
     ], get_den)
    );
  ]
  []
;;
