(* Camlpp generated file *)

open Lib_pp;;
open Format;;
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
(* $Id: location.mli 4118 2011-02-17 16:49:07Z weis $ *)

let rec print_position =
  function
   {pos_fname = s; pos_lnum = i; pos_bol = i0; pos_cnum = i1; } ->
     printf "@[<1>{"; printf "@[<1>pos_fname =@ "; print_quoted_string s;
     printf ";@]@ "; printf "@[<1>pos_lnum =@ "; print_quoted_int i;
     printf ";@]@ "; printf "@[<1>pos_bol =@ "; print_quoted_int i0;
     printf ";@]@ "; printf "@[<1>pos_cnum =@ "; print_quoted_int i1;
     printf ";@]@ "; printf "@,}@]";;

let rec print_t = function
  {loc_start = p; loc_end = p0; } ->
    printf "@[<1>{"; printf "@[<1>loc_start =@ "; print_position p;
    printf ";@]@ "; printf "@[<1>loc_end =@ "; print_position p0;
    printf ";@]@ "; printf "@,}@]";;

(** The location of an AST node,
    beginning and ending position of its corresponding source text. *)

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


(* End of Camlpp generated code *)
