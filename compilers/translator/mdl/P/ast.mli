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

(* $Id: parsetree.mli,v 1.2 2011-04-11 15:07:14 weis Exp $ *)

type operator = string;;
type label = string;;

type expression =
   | E_colon
   | E_dollar
   | E_number of string
   | E_matrix of expression list
   | E_variable of string
   | E_parameter of string
   | E_if of expression * expression * expression
   | E_binary of operator * expression * expression
   | E_unary of operator * expression
   | E_apply of expression * expression list
   | E_record_access of expression * label
   | E_bracket of expression
   | E_paren of expression
;;

type command =
   | C_if of expression * command * command
   | C_paren of command
;;
