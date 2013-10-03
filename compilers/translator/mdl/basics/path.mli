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

(** {3 Defining a path machinery to find files in the file system} *)

(** In this module, the special file descriptors corresponding to channels
  [!Pervasives.stdin] and [Pervasives.stdout] are encoded as the file name
  "-".

  Primitives to find files, open or close channels follow this
  convention to properly handle channel [stdin] and [stdout].

  The module also defines and handles file extensions as a private type.
*)

exception Empty;;
(** This exception is raised when [pop] is called and the current
   directory path is empty. *)

type file_name = string
and dir_name = string
and explicit_file_name = private string
and file_extension = private string
;;
(** The name of a file, the name of a directory, and the explicit name of a
    file. *)

val of_explicit_file_name : explicit_file_name -> file_name;;

val of_file_extension : file_extension -> string;;
val to_file_extension : string -> file_extension;;

val string_of_extension : file_extension -> string;;

val get_extension : file_name -> file_extension;;
val check_extension : file_name -> file_extension -> bool;;
val add_extension :
  file_name -> file_extension -> file_name;;
val chop_extension :
  file_name -> file_extension -> file_name;;
(** [chop_extension fname suff] removes extension [suff] from file name [fname].
    Returns [fname] if [fname] has not extension [suff]. *)
val change_extension :
  file_name -> file_extension -> file_name;;
(** The function to change the extension of an [file_name]. *)

val get_explicit_extension : explicit_file_name -> file_extension;;
val check_explicit_extension : explicit_file_name -> file_extension -> bool;;
val add_explicit_extension :
  explicit_file_name -> file_extension -> explicit_file_name;;
val chop_explicit_extension :
  explicit_file_name -> file_extension -> explicit_file_name;;
(** [chop_extension fname suff] removes extension [suff] from file name [fname].
    Returns [fname] if [fname] has not extension [suff]. *)
val change_explicit_extension :
  explicit_file_name -> file_extension -> explicit_file_name;;
(** Same as above with explicit file name arguments.
*)

type t = dir_name list;;
(** A directory path is a list of directory names. *)

val builtin_path : t;;

val builtin_source_file : file_name;;
val builtin_target_file : file_name;;
(** The names of special files [stdin] and [stdout]. *)

val get : unit -> t;;
val push : dir_name -> unit;;
val pop : unit -> unit;;
val init : t -> unit;;
(** The path machinery:
   define a current list of directories to search files into. *)

val remove : explicit_file_name -> unit;;

val open_in : file_name -> in_channel;;
val open_in_bin : file_name -> in_channel;;
val open_out : file_name -> out_channel;;
val open_out_bin : file_name -> out_channel;;
(** Opening files in the current path. Equivalent to the regular open
   primitives if the file name argument is not implicit.
   Raise [Sys_error] if the file cannot be found or cannot be opened. *)

val open_explicit_in : explicit_file_name -> in_channel;;
val open_explicit_in_bin : explicit_file_name -> in_channel;;
val open_explicit_out : explicit_file_name -> out_channel;;
val open_explicit_out_bin : explicit_file_name -> out_channel;;

val close_in : in_channel -> unit;;
val close_out : out_channel -> unit;;

val with_in_file : file_name -> (in_channel -> 'a) -> 'a;;
val with_in_file_bin : file_name -> (in_channel -> 'a) -> 'a;;
val with_out_file : file_name -> (out_channel -> 'a) -> 'a;;
val with_out_file_bin : file_name -> (out_channel -> 'a) -> 'a;;
(** Wrapping functional to securely apply a given I/O function to a file name.
    The channel argument is open with the explicit file name corresponding
    to the file name argument in the current path.
    In any case, the channel argument is closed before the functional
    application returns.
    For output versions of the [with_] functionals, if execution raises
    an exception before completion, the output file is removed.
*)

val with_explicit_in_file :
  explicit_file_name -> (in_channel -> 'a) -> 'a;;
val with_explicit_in_file_bin :
  explicit_file_name -> (in_channel -> 'a) -> 'a;;
val with_explicit_out_file :
  explicit_file_name -> (out_channel -> 'a) -> 'a;;
val with_explicit_out_file_bin :
  explicit_file_name -> (out_channel -> 'a) -> 'a;;
(** Same as above with explicit file name arguments.
*)

val find : file_name -> explicit_file_name;;
(** Return the explicit file name of the first file with the given name
    in the current directory path.
    Raise [Sys_error] if no such file can be found in the current
    directory path. *)

val exists : file_name -> bool;;
(** Test if a file with the given name exists in the current directory path. *)

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
