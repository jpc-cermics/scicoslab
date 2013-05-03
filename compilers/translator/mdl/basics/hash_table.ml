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

type ('a, 'b) t = ('a, 'b) Hashtbl.t;;

let bindings t =
  Hashtbl.fold (fun k v l -> (k, v) :: l) t []
;;

let values t =
  Hashtbl.fold (fun _k v l -> v :: l) t []
;;

let of_bindings bindings =
  let l = List.length bindings in
  let t = Hashtbl.create l in
  List.iter (fun (k, v) -> Hashtbl.add t k v) bindings;
  t
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
