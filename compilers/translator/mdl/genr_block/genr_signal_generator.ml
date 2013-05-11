(***********************************************************************)
(*                                                                     *)
(*                        SciCos compiler                              *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2012 INRIA                                               *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id: genr_sin.ml 5170 2012-01-23 17:52:54Z weis $ *)

open Mdl_block_types
open Concat_list
open Instructions
open Genr_utilities
open Genr_block
;;

let mdl_block_type =
  Mdl_basics_explicit_ast.Explicit_block_type SignalGenerator
;;

let scicos_block_type =
  scicos_block_type_for mdl_block_type
;;

let genr block_id desc =

  let get_value = Genr_utilities.get_value_string desc in

  let wave_form = get_value "WaveForm"
  and time_source = get_value "TimeSource"
  and amplitude = get_value "Amplitude"
  and frequency = get_value "Frequency"
  and units = get_value "Units" in

  let get_F () =  
      if units="Hertz" then Printf.sprintf "2*pi*(%s)" frequency else frequency 
  in

  match time_source with
  | "Use simulation time" -> (
    match wave_form with
    | "sine" ->

      let scicos_parameters = (Si "M", Sv amplitude), 
                              [Si "F", Sv (get_F ());
                               Si "P", Sv "0" ] in
      list [
        Instantiate_block (block_id, scicos_block_type);
        Set_block_parameters (block_id, scicos_parameters);
      ] 

    | "square" ->

      let get_Amin () = Printf.sprintf "-abs(%s)" amplitude
      and get_Amax () = Printf.sprintf "abs(%s)" amplitude
      and get_rule () = Printf.sprintf "(%s>=0) + 2*(%s<0)" amplitude amplitude in

      let scicos_parameters = (Si "Amin", Sv (get_Amin ())), 
                              [Si "Amax", Sv (get_Amax ());
                               Si "rule", Sv (get_rule ());
                               Si "F", Sv (get_F ())] in
      list [
        Instantiate_block (block_id, Sbt "GEN_SQR");
        Set_block_parameters (block_id, scicos_parameters);
      ] 

    | w ->  
       Say.warning
        (Printf.sprintf "Signal generator Simulink block translation: \
         Waveform %s not yet implemented" w);
       Genr_not_yet_translated.genr block_id desc
                                )
  | ts -> Say.warning
        (Printf.sprintf "Signal generator Simulink block translation: \
         Time source %s not yet implemented" ts);
       Genr_not_yet_translated.genr block_id desc
  in

add_translator mdl_block_type genr
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
