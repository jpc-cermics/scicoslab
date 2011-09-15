(***********************************************************************)
(*                                                                     *)
(*                        FoCaLize compiler                            *)
(*                                                                     *)
(*            François Pessaux                                         *)
(*            Pierre Weis                                              *)
(*            Damien Doligez                                           *)
(*                                                                     *)
(*                               LIP6  --  INRIA Rocquencourt          *)
(*                                                                     *)
(*  Copyright 2007, 2008 LIP6 and INRIA                                *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id$ *)

type position = Lexing.position = {
  pos_fname : string;
  pos_lnum : int;
  pos_bol : int;
  pos_cnum : int;
}
;;

(** The location of an AST node,
    beginning and ending position of its corresponding source text. *)
type t = {
  loc_start : position;
  loc_end : position;
}
;;

let symbol_rloc () = {
  loc_start = Parsing.symbol_start_pos ();
  loc_end = Parsing.symbol_end_pos ();
};;

let none =
  let pos_none =
    { pos_fname = ""; pos_lnum = 0; pos_bol = 0; pos_cnum = 0 } in
  { loc_start = pos_none; loc_end = pos_none }
;;

let print ppf { loc_start = loc_start; loc_end = loc_end } =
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

let print_t = print Format.std_formatter
;;
