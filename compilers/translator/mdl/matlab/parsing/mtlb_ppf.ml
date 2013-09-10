(***********************************************************************)
(*                                                                     *)
(*                           Matlab Parser                             *)
(*                                                                     *)
(*          J.Ph Chancelier, Enpc/Cermics                              *)
(*                                                                     *)
(*  Copyright 2012-2013,                                               *)
(*  Ecole Nationale des ponts et chaussées                             *)
(*  All rights reserved.                                               *)
(*                                                                     *)
(*  This file is distributed under the terms of the BSD License.       *)
(*                                                                     *)
(***********************************************************************)

(* $Id$ *)

open Format;;

(* BEGIN: From the 4.01 Format module *)
type formatter_out_functions = {
  f_out_string : string -> int -> int -> unit;
  f_out_flush : unit -> unit;
  f_out_newline : unit -> unit;
  f_out_spaces : int -> unit;
}
;;

let pp_set_formatter_out_functions ppf out_funs =
  match out_funs with
  | {
      f_out_string = pp_out_string;
      f_out_flush = pp_out_flush;
      f_out_newline = pp_out_newline;
      f_out_spaces = pp_out_spaces;
    } ->
    Format.pp_set_all_formatter_output_functions ppf
      ~out:pp_out_string ~flush:pp_out_flush
     ~newline:pp_out_newline ~spaces:pp_out_spaces
;;

let pp_get_formatter_out_functions ppf () =
  let (pp_out_string, pp_out_flush,
       pp_out_newline, pp_out_spaces) =
    Format.pp_get_all_formatter_output_functions ppf () in
  {
    f_out_string = pp_out_string;
    f_out_flush = pp_out_flush;
    f_out_newline = pp_out_newline;
    f_out_spaces = pp_out_spaces;
  }
;;
(* END: From the 4.01 Format module *)

type tag_handler = {
  tag_funs : formatter_tag_functions;
  out_funs : formatter_out_functions;
  mark_tags : bool;
}
;;

let set_tag_handler ppf h =
(*  prerr_endline "Setting the tag handler to a ppf argument";*)
  pp_set_formatter_tag_functions ppf h.tag_funs;
  pp_set_formatter_out_functions ppf h.out_funs;
  pp_set_mark_tags ppf h.mark_tags;
;;

let get_tag_handler ppf =
(*  prerr_endline "Getting the tag handler of a ppf argument";*)
 {
   tag_funs = pp_get_formatter_tag_functions ppf ();
   out_funs = pp_get_formatter_out_functions ppf ();
   mark_tags = pp_get_mark_tags ppf ();
 }
;;

let matlab_tag_handlers = ref [];;
let push_tag_handler h =
(*  prerr_endline "Adding a tag handler to the stack";*)
  matlab_tag_handlers := h :: !matlab_tag_handlers
and top_tag_handler () =
(*  prerr_endline "Getting top tag handler";*)
  match !matlab_tag_handlers with
  | [] -> failwith "top_tag_handler"
  | h :: _ -> h
and pop_tag_handler () =
  match !matlab_tag_handlers with
  | [] -> failwith "pop_tag_handler"
  | _ :: hs ->
(*    prerr_endline "Removing a tag handler from the stack";*)
    matlab_tag_handlers := hs
;;

let make_matlab_ppf ppf =

  let ppf_tag_handler = get_tag_handler ppf in

  let matlab_out_newline () =
    ppf_tag_handler.out_funs.f_out_string " ...\n" 0 5 in

  let regular_out_newline () =
    ppf_tag_handler.out_funs.f_out_string "\n" 0 1 in

  let rec matlab_mark_open_tag = function
    | "m" | "" ->
      push_tag_handler (get_tag_handler ppf);
      set_tag_handler ppf matlab_tag_handler;
(*      "(.matlab." *)
      ""
    | "n" ->
      push_tag_handler (get_tag_handler ppf);
      set_tag_handler ppf regular_tag_handler;
(*      "(.regular." *)
      ""
    | tag -> ppf_tag_handler.tag_funs.mark_open_tag tag

  and matlab_mark_close_tag = function
    | "m" | "" ->
      let ppf_tag_handler = top_tag_handler () in
      set_tag_handler ppf ppf_tag_handler;
      pop_tag_handler ();
(*      ".matlab.)" *)
      ""
    | "n" ->
      let ppf_tag_handler = top_tag_handler () in
      set_tag_handler ppf ppf_tag_handler;
      pop_tag_handler ();
(*      ".regular.)" *)
      ""
    | tag -> ppf_tag_handler.tag_funs.mark_close_tag tag

  and matlab_tag_handler = {
    tag_funs = {
      ppf_tag_handler.tag_funs with
      mark_open_tag = matlab_mark_open_tag;
      mark_close_tag = matlab_mark_close_tag;
    };
    out_funs = {
      ppf_tag_handler.out_funs with
      f_out_newline = matlab_out_newline;
    };
    mark_tags = true;
  }

  and regular_tag_handler = {
    tag_funs = {
      ppf_tag_handler.tag_funs with
      mark_open_tag = matlab_mark_open_tag;
      mark_close_tag = matlab_mark_close_tag;
    };
    out_funs = {
      ppf_tag_handler.out_funs with
      f_out_newline = regular_out_newline;
    };
    mark_tags = true;
  } in

  pp_set_formatter_tag_functions ppf matlab_tag_handler.tag_funs;
  pp_set_mark_tags ppf matlab_tag_handler.mark_tags;
  ppf
;;

let matlab_printer printer ppf ast =
  let mark_tags = pp_get_mark_tags ppf () in
  printer (make_matlab_ppf ppf) ast;
  pp_set_mark_tags ppf mark_tags;
;;

let make_sprinter mk_ppf printer ast =
  let b = Buffer.create 1024 in
  let ppf = make_formatter (Buffer.add_substring b) ignore in
  printer (mk_ppf ppf) ast;
  pp_print_flush ppf ();
  Buffer.contents b;
;;

let matlab_sprinter printer ast = make_sprinter make_matlab_ppf printer ast;;

(*
let make_single_line_ppf ppf =
  let out_functions = pp_get_formatter_out_functions ppf () in
  pp_set_formatter_out_functions
    ppf { out_functions with
          f_out_newline = (fun () -> pp_print_char ppf ' ');
        };
  ppf
;;

let single_line_sprinter printer ast =
  make_sprinter make_single_line_ppf printer ast
;;
*)
let single_line_sprinter printer ast =
  matlab_sprinter printer ast
;;

(* Examples:

let ppf = make_matlab_ppf (Format.formatter_of_out_channel stdout);;

let p fmt = Format.fprintf ppf fmt;;

p "@[<v>@{@[<v>poi@{<n>@ @}@ poi@]@}toto@ @]@."
;;

p "@{<n>\
    toto;@{\
           @[<v>function@ \
           @{<n>\
             poipoi.@ \
             poipoi.\
           @}@ \
           toto\
           @]\
         @}\
   @}\
   @."
;;
*)

(*
 Local Variables:
  compile-command: "cd ../..; make"
  End:
*)
