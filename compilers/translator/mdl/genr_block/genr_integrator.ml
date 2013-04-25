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

(* $Id: genr_discrete_pulse_generator.ml 5010 2011-10-20 18:21:51Z weis $ *)

open Mdl_block_types
open Mdl_basics_explicit_ast
open Instructions
open Genr_utils
open Genr_utilities
open Genr_block
;;

let mdl_block_type = Explicit_block_type Integrator;;

let scicos_block_type =
  Genr_utilities.scicos_block_type_for mdl_block_type
;;

let genr block_id desc =

(* let saturation = get_value_bool desc "LimitOutput" in

  let maxp = get_value_int desc "UpperSaturationLimit"
  and lowp = get_value_int desc "LowerSaturationLimit"
  and x0 = get_value_string desc "InitialCondition" in *)
  let external_reset = get_value_string desc "ExternalReset"
  and initial_condition_source =
    get_value_string desc "InitialConditionSource" in

  match external_reset, initial_condition_source with
  | "none", "internal" ->
    Genr_utilities.genr_code_for mdl_block_type
      [ Scicos_arg "x0", Simulink_arg "InitialCondition";
        Scicos_arg "reinit", Scicos_value "0";
        Scicos_arg "satur", Simulink_arg_bool "LimitOutput";
        Scicos_arg "maxp", Simulink_arg "UpperSaturationLimit";
        Scicos_arg "lowp", Simulink_arg "LowerSaturationLimit"; ]
      [] block_id desc

  | "none", "external" ->
    (* FIXME not a failwith *)
    failwith
      "Integrator Simulink block translation: external not yet implemented"
  | ("rising" | "falling" | "either" | "level" | "level hold" as s), _ ->
    Say.warning
      (Printf.sprintf
         "Integrator Simulink block translation: \
          %S configuration is not yet implemented" s);
    Genr_not_yet_translated.genr block_id desc
  | _external_reset, _ ->
    let in_port1_name = "in1"
    and in_port2_name = "in2"
    and out_port_name = "out"
    and integrator_name = "integrator"
    and event_gen_name = "event_gen" in

    let in_port1 =
      Genr_utilities.in_port_in_scsm0 in_port1_name "1" (0, 1) in
    let in_port2 =
      Genr_utilities.in_port_in_scsm0 in_port2_name "2" (0, 0) in
    let out_port =
      Genr_utilities.out_port_in_scsm0 out_port_name "1" (3, 0) in
    let integrator =
      Genr_utilities.
      add_block_body_in_scsm0 integrator_name
        (genr_instructions_for mdl_block_type
           [
            Scicos_arg "x0", Simulink_arg "InitialCondition";
            Scicos_arg "reinit", Scicos_value "0";
            Scicos_arg "satur", Simulink_arg_bool "LimitOutput";
            Scicos_arg "maxp", Simulink_arg "UpperSaturationLimit";
            Scicos_arg "lowp", Simulink_arg "LowerSaturationLimit";
           ]
           [] blk0 desc)
        (1, 0) in

    let event_gen =
      Genr_utilities.
      add_block_body_in_scsm0 event_gen_name
        (genr_instructions_for_scicos_block_type (Sbt "EVTGEN_f")
           [
            Scicos_arg "tt", Scicos_value "0";
           ]

           [] blk0 desc)
        (1, 1) in

    let links = [
      Genr_utilities.add_link_in_scsm0 in_port1_name 1 integrator_name 1 [];
      add_link_in_scsm0 in_port2_name 1 integrator_name 2 [];
      add_link_in_scsm0 integrator_name 1 out_port_name 1 [];
      Genr_utilities.add_event_link_in_scsm0  event_gen_name 1 integrator_name 1 [];
    ] in

    let super_body = [
      in_port1;
      in_port2;
      out_port;
      integrator;
      event_gen;
      links;
    ] in

  super_block_in_scsm0 block_id super_body
;;

add_translator mdl_block_type genr
;;

(*
function txt=addIntegrator(txt,para,nin,nout)

    if para.LimitOutput==off then sat="0", else sat="1",end
    maxp=para.UpperSaturationLimit
    minp=para.LowerSaturationLimit
    x0=para.InitialCondition
  if para.ExternalReset=="none" & para.InitialConditionSource=="internal" then
    txt($+1)=ID+"%blk=instantiate_block('"INTEGRAL_m'")"
    txt($+1)=ID+'%exprs='+sci2exp([x0;"0";sat;maxp;minp],0)
    txt($+1)=ID+"%blk=set_block_parameters(%blk,%exprs)"
  elseif para.ExternalReset=="none" & para.InitialConditionSource=="external" then

txt($+1)=ID+"%blk=instantiate_block(""SUPER_f"")"
txt($+1)=ID+"%blk.graphics.gr_i(1)="" """
txt($+1)=ID+"scsm0=instantiate_diagram()"
txt($+1)=ID+"scsm0=set_diag_bkgcolor(scsm0,8)"
txt($+1)=ID+"scsm0 = set_diagram_location(scsm0,[423,142,1053,572],1.4)"

txt($+1)=ID+"%blk0=instantiate_block(""IN_f"")"
txt($+1)=ID+"%blk0=set_block_bkgcolor(%blk0,8)"
txt($+1)=ID+"%blk0=set_block_flip(%blk0,%t)"
txt($+1)=ID+"%blk0=set_block_ident(%blk0,''"")"
txt($+1)=ID+"%blk0=set_block_orig(%blk0,[157.704,247.07733])"
txt($+1)=ID+"%blk0=set_block_sz(%blk0,[20,20])"
txt($+1)=ID+"%blk0=set_block_theta(%blk0,0)"
txt($+1)=ID+"%exprs=.."
txt($+1)=ID+"[""1"";""-1"";""-1""]"
txt($+1)=ID+"%blk0=set_block_parameters(%blk0,%exprs)"
txt($+1)=ID+"[scsm0,%l] = add_block(scsm0,%blk0)"
txt($+1)=ID+"%blk0=instantiate_block(""OUT_f"")"
txt($+1)=ID+"%blk0=set_block_bkgcolor(%blk0,8)"
txt($+1)=ID+"%blk0=set_block_flip(%blk0,%t)"
txt($+1)=ID+"%blk0=set_block_ident(%blk0,''"")"
txt($+1)=ID+"%blk0=set_block_orig(%blk0,[374.03733,207.944])"
txt($+1)=ID+"%blk0=set_block_sz(%blk0,[20,20])"
txt($+1)=ID+"%blk0=set_block_theta(%blk0,0)"
txt($+1)=ID+"%exprs=.."
txt($+1)=ID+"""1"""
txt($+1)=ID+"%blk0=set_block_parameters(%blk0,%exprs)"
txt($+1)=ID+"[scsm0,%l] = add_block(scsm0,%blk0)"
txt($+1)=ID+"%blk0=instantiate_block(""INTEGRAL_m"")"

txt($+1)=ID+"%blk0=set_block_nin(%blk0,"+string(2)+")"
txt($+1)=ID+"%blk0=set_block_evtnin(%blk0,"+string(1)+")"

txt($+1)=ID+"%blk0=set_block_bkgcolor(%blk0,8)"
txt($+1)=ID+"%blk0=set_block_flip(%blk0,%t)"
txt($+1)=ID+"%blk0=set_block_ident(%blk0,''"")"
txt($+1)=ID+"%blk0=set_block_orig(%blk0,[280.904,197.944])"
txt($+1)=ID+"%blk0=set_block_sz(%blk0,[40,40])"
txt($+1)=ID+"%blk0=set_block_theta(%blk0,0)"
txt($+1)=ID+"%exprs=.."
txt($+1)=ID+sci2exp([x0;"1";sat;maxp;minp],0)
txt($+1)=ID+"%blk0=set_block_parameters(%blk0,%exprs)"
txt($+1)=ID+"[scsm0,%l] = add_block(scsm0,%blk0)"
txt($+1)=ID+"%blk0=instantiate_block(""IN_f"")"
txt($+1)=ID+"%blk0=set_block_bkgcolor(%blk0,8)"
txt($+1)=ID+"%blk0=set_block_flip(%blk0,%t)"
txt($+1)=ID+"%blk0=set_block_ident(%blk0,''"")"
txt($+1)=ID+"%blk0=set_block_orig(%blk0,[155.504,182.544])"
txt($+1)=ID+"%blk0=set_block_sz(%blk0,[20,20])"
txt($+1)=ID+"%blk0=set_block_theta(%blk0,0)"
txt($+1)=ID+"%exprs=.."
txt($+1)=ID+"[""2"";""-1"";""-1""]"
txt($+1)=ID+"%blk0=set_block_parameters(%blk0,%exprs)"
txt($+1)=ID+"[scsm0,%l] = add_block(scsm0,%blk0)"
txt($+1)=ID+"scsm0 = add_explicit_link(scsm0,[4,1],[3,2],[])"
txt($+1)=ID+"scsm0 = add_explicit_link(scsm0,[3,1],[2,1],[])"
txt($+1)=ID+"scsm0 = add_explicit_link(scsm0,[1,1],[3,1],[])"
txt($+1)=ID+"%blk0=instantiate_block(""EVTGEN_f"")"
txt($+1)=ID+"%blk0=set_block_bkgcolor(%blk0,8)"
txt($+1)=ID+"%blk0=set_block_flip(%blk0,%t)"
txt($+1)=ID+"%blk0=set_block_ident(%blk0,''"")"
txt($+1)=ID+"%blk0=set_block_orig(%blk0,[280.904,299.144])"
txt($+1)=ID+"%blk0=set_block_sz(%blk0,[40,40])"
txt($+1)=ID+"%blk0=set_block_theta(%blk0,0)"
txt($+1)=ID+"%exprs=.."
txt($+1)=ID+"""0"""
txt($+1)=ID+"%blk0=set_block_parameters(%blk0,%exprs)"
txt($+1)=ID+"[scsm0,%l] = add_block(scsm0,%blk0)"
txt($+1)=ID+"scsm0 = add_event_link(scsm0,[8,1],[3,1],[])"

txt($+1)=ID+"%blk=fill_superblock(%blk,scsm0)"

  else
    warning('This configuration of Integrator not supported yet.'),
    txt($+1)=ID+"%blk=instantiate_block('"SUPER_f'")"
    txt($+1)=ID+"%blk.graphics.gr_i(1)='" '""
    diagName="Integrator"

   context='//   Integrator'
   paras=getfield(1,para)
   np=size(paras,"*")-2
   for ii=1:np
       context(ii+1)=paras(2+ii)+"="+sci2exp(para(paras(2+ii)),0)
   end

   txt=create_empty_scsm1(txt,nin,nout,context,diagName)
   txt($+1)=ID+"%blk=fill_superblock(%blk,scsm1)"

  end
endfunction

*)
