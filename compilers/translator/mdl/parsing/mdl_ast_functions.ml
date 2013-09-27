(***********************************************************************)
(*                                                                     *)
(*                        Simport                                      *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2010 INRIA                                               *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id: mdl_parser.mly 6019 2013-09-24 15:38:10Z cfranchi $ *)

let mk_binding id v =
  { Binding.bound_ident = id; bound_value = v; }
;;

let port_ident = "Port";;
let port_number_ident = "PortNumber";;
let treat_as_atomic_unit_ident = "TreatAsAtomicUnit";;
let dimension_ident = "Dimension";;

let mk_port_binding = mk_binding port_ident;;
let mk_port_number_binding = mk_binding port_number_ident;;
let mk_treat_as_atomic_unit_binding = mk_binding treat_as_atomic_unit_ident;;
let mk_dimension_binding = mk_binding dimension_ident;;

let make_block_interface_parameter pname ptype =
  mk_binding pname ptype
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
