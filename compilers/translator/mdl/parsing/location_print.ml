(* Camlpp generated file *)

open Format;;
open Lib_print;;
open Location;;

(***********************************************************************)
(*                                                                     *)
(*                        FoCaLize compiler                            *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*            Damien Doligez                                           *)
(*            François Pessaux                                         *)
(*                                                                     *)
(*                               LIP6  --  INRIA Rocquencourt          *)
(*                                                                     *)
(*  Copyright 2007, 2008 LIP6 and INRIA                                *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)
(* $Id$ *)

let rec print_position ppf =
  function
   {pos_fname = s; pos_lnum = i; pos_bol = i0; pos_cnum = i1; } ->
     fprintf ppf "@[<1>{"; fprintf ppf "@[<1>pos_fname =@ ";
     print_quoted_string ppf s;
     fprintf ppf ";@]@ "; fprintf ppf "@[<1>pos_lnum =@ ";
     print_quoted_int ppf i;
     fprintf ppf ";@]@ "; fprintf ppf "@[<1>pos_bol =@ ";
     print_quoted_int ppf i0;
     fprintf ppf ";@]@ "; fprintf ppf "@[<1>pos_cnum =@ ";
     print_quoted_int ppf i1;
     fprintf ppf ";@]@ "; fprintf ppf "@,}@]";;

let rec print_t ppf = function
  {loc_start = p; loc_end = p0; } ->
    fprintf ppf "@[<1>{"; fprintf ppf "@[<1>loc_start =@ "; print_position ppf p;
    fprintf ppf ";@]@ "; fprintf ppf "@[<1>loc_end =@ "; print_position ppf p0;
    fprintf ppf ";@]@ "; fprintf ppf "@,}@]";;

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
