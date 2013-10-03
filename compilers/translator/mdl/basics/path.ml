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

(* $Id$ *)

(** {3 The path machinery} *)

(** We define a current list of directories to look up for finding files. *)

exception Empty;;

type file_name = string
and dir_name = string
and explicit_file_name = string
and file_extension = string
;;

external of_explicit_file_name :
  explicit_file_name -> file_name = "%identity";;

external of_file_extension :
  file_extension -> string = "%identity";;

let to_file_extension s =
  if s = "" then s else
  match s.[0] with
  | '.' -> s
  | c ->
    invalid_arg (Printf.sprintf
      "Path.to_file_extension: first character of %S is %C; it should be %C."
      s c '.')
;;

let std_io_file = "-";;
let builtin_source_file = std_io_file;;
let builtin_target_file = std_io_file;;

let string_of_extension ext = ext;;

let check_extension fname ext =
  fname = std_io_file ||
  Filename.check_suffix (Filename.basename fname) ext
;;

let add_extension fname ext =
  if fname = std_io_file then fname else
  fname ^ ext
;;

let get_extension fname =
  try
    let fname = Filename.basename fname in
    let pos = String.rindex fname '.' in
    to_file_extension (String.sub fname pos (String.length fname - pos))
  with
  | Not_found -> to_file_extension ""
;;

let chop_extension fname ext =
  if Filename.check_suffix fname ext
  then Filename.chop_suffix fname ext
  else fname
;;

let change_extension fname ext =
  add_extension (chop_extension fname (get_extension fname)) ext
;;

let check_explicit_extension = check_extension;;
let add_explicit_extension = add_extension;;
let get_explicit_extension = get_extension;;
let chop_explicit_extension = chop_extension;;
let change_explicit_extension = change_extension;;

type t = dir_name list;;
(** A directory path is a list of directory names. *)

let is_readable_directory d =
  try ignore (Sys.readdir d); true with
  | _ -> false
;;

let builtin_path = ["."];;

let push, pop, init, get =

  let path = ref [] in

  let push d =
   if not (Sys.file_exists d) then
     failwith (Printf.sprintf "Path.push: %s no such directory" d) else
   if not (Sys.is_directory d) then
     failwith (Printf.sprintf "Path.push: %s is not a directory" d) else
   if not (is_readable_directory d) then
     failwith (Printf.sprintf "Path.push: directory %s can not be read" d) else
   path := d :: !path in

  push,
  (fun () ->
   match !path with
   | [] -> raise Empty
   | _ :: rest -> path := rest),
  (fun l -> path := l),
  (fun () -> !path)
;;

let kfind_path f path s =
  try f s with
  | Sys_error _ as x ->

    let rec do_in = function
      | [] -> raise x
      | p :: pts ->
        let fname = Filename.concat p s in
        (* In case of debugging:
        Printf.eprintf "find_path %s\n" fname; *)
        try f fname with
        | Sys_error _ -> do_in pts in
    do_in path
 (** val kfind_path : (explicit_file_name -> 'a) -> t -> file_name -> 'a;;
   [kfind_path f path s] applies [f] on any file named [s] in
   the path, and returns the result of the first call that does not
   fail by raising the exception [Sys_error].
   For instance, [kfind_path open_in (Path.get ()) "foo"] searches the
   current path for a file ["foo"] and returns an input channel to that
   file. *)
;;

let kfind f fname =
  if Filename.is_implicit fname
  then kfind_path f (get ()) fname
  else f fname
;;

let remove efname =
  if efname <> std_io_file then
    Sys.remove efname
;;

let path_open_in kfind open_in fname =
  if fname = std_io_file then Pervasives.stdin else
  kfind open_in fname
;;

let open_in = path_open_in kfind Pervasives.open_in;;
let open_in_bin = path_open_in kfind Pervasives.open_in_bin;;

let identity x = x;;

let open_explicit_in = path_open_in identity Pervasives.open_in;;
let open_explicit_in_bin = path_open_in identity Pervasives.open_in_bin;;

let path_open_out kfind open_out fname =
  if fname = std_io_file then Pervasives.stdout else
  kfind open_out fname
;;

let open_out = path_open_out kfind Pervasives.open_out;;
let open_out_bin = path_open_out kfind Pervasives.open_out_bin;;

let open_explicit_out = path_open_out identity Pervasives.open_out;;
let open_explicit_out_bin = path_open_out identity Pervasives.open_out_bin;;

let close_in ic =
  if ic != stdin then Pervasives.close_in ic
;;

let close_out oc =
  if oc != stdout then Pervasives.close_out oc
;;

let path_with_in_file open_in fname f =
  let ic = open_in fname in
  let r =
    try
      f ic
    with
    | x ->
      close_in ic;
      raise x in
  close_in ic;
  r
;;

let with_in_file fname = path_with_in_file open_in fname;;
let with_in_file_bin fname = path_with_in_file open_in_bin fname;;
let with_explicit_in_file fname = path_with_in_file open_explicit_in fname;;
let with_explicit_in_file_bin fname =
  path_with_in_file open_explicit_in_bin fname
;;

let path_with_out_file open_out fname f =
  let ic = open_out fname in
  let r =
    try
      f ic
    with
    | x ->
      close_out ic;
      remove fname;
      raise x in
  close_out ic;
  r
;;

let with_out_file fname = path_with_out_file open_out fname;;
let with_out_file_bin fname = path_with_out_file open_out_bin fname;;
let with_explicit_out_file fname = path_with_out_file open_explicit_out fname;;
let with_explicit_out_file_bin fname =
  path_with_out_file open_explicit_out_bin fname
;;

let find fname =
  if fname = std_io_file then fname else
  kfind (fun s -> if Sys.file_exists s then s else raise (Sys_error s)) fname
;;

let exists fname =
  fname = std_io_file ||
  try kfind
        (fun s -> Sys.file_exists s || raise (Sys_error s)) fname with
  | Sys_error _ -> false
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
