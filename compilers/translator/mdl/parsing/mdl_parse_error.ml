(***********************************************************************)
(*                                                                     *)
(*                        SciCos compiler                              *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2010 INRIA                                               *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id$ *)

type reason = string;;

type error =
  | Wrong_integer of string * reason
  | Not_an_integer of string * reason
  | Duplicated_defaults_section of string
  | Unknown_connect_type of string
  | Unknown_line_type of string
  | Unknown_alignment of string
  | Unknown_array_type of string
  | Unknown_block_type of string
  | Unknown_boolean of string
  | Invalid_string_specification of string * string
;;

exception Error of Location.t * error;;

let report_error ppf = function
  | Wrong_integer (i, reason) ->
    Format.fprintf ppf "wrong integer ``%s'', %s" i reason

  | Not_an_integer (v, reason) ->
    Format.fprintf ppf "the value ``%s''is not an integer, %s" v reason

  | Duplicated_defaults_section s ->
    Format.fprintf ppf "the defaults section ``%s''is duplicated" s

  | Unknown_connect_type s ->
    Format.fprintf ppf "unknown connection type ``%s''" s

  | Unknown_line_type s ->
    Format.fprintf ppf "unknown line type ``%s''" s

  | Unknown_alignment s ->
    Format.fprintf ppf "unknown alignment ``%s''" s

  | Unknown_array_type s ->
    Format.fprintf ppf "unknown array type ``%s''" s

  | Unknown_block_type s ->
    Format.fprintf ppf "unknown block type ``%s''" s

  | Unknown_boolean s ->
    Format.fprintf ppf "unknown boolean ``%s''" s

  | Invalid_string_specification (s, reason) ->
    Format.fprintf ppf "invalid string specification ``%s'' %s" s reason
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
