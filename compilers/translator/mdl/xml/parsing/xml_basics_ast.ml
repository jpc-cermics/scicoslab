(***********************************************************************)
(*                                                                     *)
(*                        Simport                                      *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2013-2013 INRIA                                          *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id: xml_basics_ast.ml 6062 2013-09-29 20:02:17Z weis $ *)

type text = string;;
type char_data_text = text;;

type xml_name = string;;

let not_x c = c <> 'x';;
let not_m c = c <> 'm';;
let not_l c = c <> 'l';;
let not_dash c = c <> '-';;
let not_colon c = c <> ':';;

let to_xml_name nm =
  let len = String.length nm in
  match len with
  | 0 -> assert false
  | 1 | 2 -> nm
  | _len ->
    if not_x nm.[0] then nm else
    if not_m nm.[1] then nm else
    if not_l nm.[2] then nm else
    if len >= 4 && not_colon nm.[3] then nm else
    failwith (Format.sprintf "%S is not a valid xml name" nm)
;;

external of_xml_name :
  xml_name -> string = "%identity";;

type pi_target = xml_name;;

let to_pi_target xml_nm =
  let nm = of_xml_name xml_nm in
  let len = String.length nm in
  match len with
  | 0 -> assert false
  | 1 | 2 -> xml_nm
  | _len ->
    if not_x nm.[0] then xml_nm else
    if not_m nm.[1] then xml_nm else
    if not_l nm.[2] then xml_nm else
    if len >= 4 && not_dash nm.[3] then xml_nm else
    failwith (Format.sprintf "%S is not a valid pi target" nm)
;;

external of_pi_target :
  pi_target -> xml_name = "%identity";;

type tag_name = xml_name;;
type tag_attribute_name = xml_name;;
type entity_name = xml_name;;
type notation_name = xml_name;;

type att_value_text = string;;

type reference =
  | Char_ref of int32
  | Entity_ref of entity_name
;;

type att_value = att_value_elem list
and att_value_elem =
  | Att_value_text of att_value_text
  | Att_value_reference of reference
;;

(*
 Local Variables:
  compile-command: "cd ../..; make"
 End:
*)
