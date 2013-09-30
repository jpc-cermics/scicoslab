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
and file_suffix = Suffix of string
;;

external of_explicit_file_name :
  explicit_file_name -> file_name = "%identity";;

let std_io_file = "-";;
let builtin_source_file = std_io_file;;
let builtin_target_file = std_io_file;;

let check_suffix fname (Suffix suff) =
  fname = std_io_file ||
  Filename.check_suffix fname suff
;;

let add_suffix fname (Suffix suff) =
  if fname = std_io_file then fname else
  fname ^ suff
;;

let suffix fname =
  try
    let pos = String.rindex fname '.' in
    Suffix (String.sub fname pos (String.length fname - pos))
  with
  | Not_found -> Suffix ""
;;

let chop_suffix fname (Suffix suff) =
  if Filename.check_suffix fname suff
  then Filename.chop_suffix fname suff
  else fname
;;

let string_of_suffix (Suffix suff) = suff;;

let change_suffix checker efname suff =
  checker efname;
  let fname = chop_suffix efname (suffix efname) in
  add_suffix fname suff
;;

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

let remove fname =
  if fname <> std_io_file then
    Sys.remove fname
;;

let open_in fname =
  if fname = std_io_file then Pervasives.stdin else
  kfind Pervasives.open_in fname
;;
let open_in_bin  fname =
  if fname = std_io_file then Pervasives.stdin else
  kfind Pervasives.open_in_bin fname
;;

let open_out fname =
  if fname = std_io_file then Pervasives.stdout else
  kfind Pervasives.open_out fname
;;
let open_out_bin fname =
  if fname = std_io_file then Pervasives.stdout else
  kfind Pervasives.open_out_bin fname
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

let close_in ic =
  if ic != stdin then Pervasives.close_in ic
;;

let close_out oc =
  if oc != stdout then Pervasives.close_out oc
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
