(***********************************************************************)
(*                                                                     *)
(*                           Objective Caml                            *)
(*                                                                     *)
(*            Pierre Weis, projet Cristal, INRIA Rocquencourt          *)
(*                                                                     *)
(*  Copyright 1999 Institut National de Recherche en Informatique et   *)
(*  en Automatique.  Distributed only by permission.                   *)
(*                                                                     *)
(***********************************************************************)

(* Runtime library for pretty-printers generated with camlpp.*)

open Format;;

(* Printing tokens that must be escaped.
   These escapes are not in the sense of String.escaped or
   Char.escaped, since accented chars should not be replaced by the
   decimal encoding of their ascii    code.

  Negative integers and floating point numbers are also delimited with parens
  to be easily parsed back.
*)

(* Printing strings with quotes. *)
let escape_string s =
  let more = ref 0 in
  for i = 0 to String.length s - 1 do
   match s.[i] with
   | '\\' | '"' -> incr more
   |  _ -> ()
  done;
  if !more = 0 then s else
  let res = String.create (String.length s + !more) in
  let j = ref 0 in
  for i = 0 to String.length s - 1 do
   let c = s.[i] in
   match c with
   | '\\' | '"' -> res.[!j] <- '\\'; incr j; res.[!j] <- c; incr j
   | _ -> res.[!j] <- c; incr j
  done;
  res
;;

let escape_char c = if c = '\'' then "\\\'" else String.make 1 c;;

let print_quoted_string ppf s = fprintf ppf "\"%s\"" (escape_string s);;
let print_quoted_char ppf c = fprintf ppf "'%s'" (escape_char c);;
let print_quoted_int ppf i =
  if i < 0 then fprintf ppf "(%d)" i else fprintf ppf "%d" i
;;
let print_quoted_float ppf f =
  if f <= 0.0 then fprintf ppf "(%f)" f else fprintf ppf "%f" f
;;

(* Iterators *)
let print_list f ppf l =
  let rec pl ppf = function
  | [] -> ()
  | x :: xs -> fprintf ppf "%a;@ %a" f x pl xs in
  fprintf ppf "@[<1>[ %a@;<0 -1>]@]" pl l
;;

let print_array f ppf v =
  let lim = Array.length v in
  let rec loop ppf i =
    if i < lim then fprintf ppf "%a;@ %a" f v.(i) loop (succ i) in
  fprintf ppf "@[<2>[| %a@;<0 -2>|]@]" loop 0
;;

let print_option f ppf = function
  | None -> fprintf ppf "%s" "None"
  | Some x -> fprintf ppf "@[<1>Some@ %a@]" f x
;;

let print_bool ppf = function
  | true -> fprintf ppf "%s" "true" | _ -> fprintf ppf "%s" "false"
;;

let print_poly ppf _ = fprintf ppf "%s" "<poly>";;

(* End of runtime library *)
