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
(* Camlpp generated file *)

open Location;;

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

(** The location of an AST node,
    beginning and ending position of its corresponding source text. *)

let print_t ppf { loc_start = loc_start; loc_end = loc_end } =
  let file_name =
    let fname = loc_start.pos_fname in
    if fname <> "" then fname else Configuration.get_source_file () in
  if loc_start.pos_lnum = loc_end.pos_lnum then
   (* Starts and ends on a same line. *)
    Format.fprintf ppf "File \"%s\", line %d, characters %d-%d"
      file_name loc_start.pos_lnum
      (loc_start.pos_cnum - loc_start.pos_bol)
      (loc_end.pos_cnum - loc_end.pos_bol)
  else
    Format.fprintf ppf
      "File \"%s\", line %d, character %d, line %d, character %d"
      file_name loc_start.pos_lnum (loc_start.pos_cnum - loc_start.pos_bol)
      loc_end.pos_lnum (loc_end.pos_cnum - loc_end.pos_bol)
;;

(* End of Camlpp generated code *)

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
