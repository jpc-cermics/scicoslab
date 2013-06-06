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

open Ast_node_utils;;
open Mtlb_ast;;

(* val mk_dummy_ast_node :
   'a -> ('a, Ast_node.ast_node_info) Ast_node.ast_node;; *)
let mk_dummy_ast_node desc =
  Ast_node_utils.make_dummy_ast_node desc Mtlb_ast.ParsingMtlb
;;

(** val mk : 'a -> ('a, Ast.ast_node_info) Ast_node.ast_node;; *)
let mk desc =
  Ast_node_utils.make_ast_node (get_symbol_loc ()) desc Mtlb_ast.ParsingMtlb
;;

let change_ast_desc node desc =
  Ast_node_utils.change_ast_node_contents node desc Mtlb_ast.ParsingMtlb
;;

(* test if an Exprsep is an assign *)

let rec get_assign = function
  | Expression(e) ->
      let e1 = match e.Ast_node.ast_desc with
      | AssignExpr(assign) -> [assign]
      | SimpleExpr(e2) ->
          let e3 = match e2.Ast_node.ast_desc with
          | ColonExpr([e4]) ->
              let e4 = match e4.Ast_node.ast_desc with
              | PrimaryExpr(e5) ->
          let e6 = match e5.Ast_node.ast_desc with
          | PexpExpression(expression) ->
              get_assign(Expression(expression))
          | _ -> [] in
          e6
              | _ -> [] in
              e4
          | _ -> [] in
          e3
      | _ -> [] in
      e1
  | _ -> []
;;

(* test if an Exprsep is an expression *)

let get_expr = function
  | Expression(e) ->
      let e1 = match e.Ast_node.ast_desc with
      | SimpleExpr(_expr) -> [Expression(e)]
      | _ -> [] in e1
  | _ -> []
;;

(* test if an Exprsep is an assign followed bycomments *)

let rec exprseps_are_comments = function
  | [] -> true
  | desc :: exprseps ->
      ( match desc with
      | Exprsep({ Ast_node.ast_desc = e; _;},_) ->
          ( match e with
          | Pcomments(_)
          | Dcomments(_) -> exprseps_are_comments(exprseps)
          | _ -> false))
;;

(* splits an exprseps_split in two expseps
 * the first one contains an expseps starting with assign and followed by possible comments
 * the second one contains exprseps which are not assign ops
 *)

let exprseps_assign_split = function
    [] -> ([],[])
  | Exprsep(x,y):: exprseps ->
      let x1 = x.Ast_node.ast_desc in
      let new_assign = (get_assign x1 ) in
      if new_assign<>[] then
        let desc2 = AssignExpr(List.hd new_assign) in
        let node2 = { x with Ast_node.ast_desc = desc2;} in
        let node3 = { x with Ast_node.ast_desc = Expression(node2);} in
        let new_exprsep = (Exprsep(node3,y)) in
        if exprseps_are_comments(exprseps) then
          (new_exprsep:: exprseps,[])
        else
          ([new_exprsep],exprseps)
      else
        ([],Exprsep(x,y):: exprseps)
;;

(* splits a list of exprseps: gather the leading comments
 * then an assign then the rest *)

let rec exprseps_list_assign_split flag co assign rest = function
    [] -> (co,assign,rest)
  | x::xs ->
      if flag && (exprseps_are_comments x) then
        exprseps_list_assign_split flag (x::co) assign rest xs
      else
        (* first expression which is not a comment *)
        let (assign,y) = exprseps_assign_split x in
        (co, assign, (if y=[] then xs else y::xs))
;;

(* UTILITY 1 *)

(* check that exprs is composed only of comments *)

let rec exprseps_are_comments exprseps =
  match exprseps with
  | [] -> true
  | exprsep :: exprseps ->
      ( match exprsep.Ast_node.ast_desc with
      | Exprsep({ Ast_node.ast_desc = e; _;},_) ->
          ( match e with
          | Pcomments(_)
          | Dcomments(_) -> exprseps_are_comments(exprseps)
          | _ -> false))
;;

let exprs_are_comments exprs =
  exprseps_are_comments exprs.Ast_node.ast_desc
;;


(* checks that an expr is of type Expression({SimpleExpr(..) } *)

let check_expr expr =
  match expr.Ast_node.ast_desc with
  | Expression(e) ->
      ( match e.Ast_node.ast_desc with
      | SimpleExpr(_expr) -> true
      | _ -> false )
  | _ -> false
;;

(* checks that an exprsep contains an expression *)

let check_exprsep exprsep =
  match exprsep.Ast_node.ast_desc with
  | Exprsep(x,_) -> check_expr x
;;

(* splits an exprs in two exprs:
 * the first one contains an expression followed by possible comments
 * the second one contains the rest the second one is
 *)

let exprs_split exprs =
  match exprs.Ast_node.ast_desc with
  | [] -> (exprs, {exprs with Ast_node.ast_desc=[];} )
  | exprsep :: exprseps ->
      let ( exprs_desc1, exprs_desc2 ) =
        if check_exprsep exprsep then
          if exprseps_are_comments(exprseps) then
            ( exprsep :: exprseps , [])
          else
            ( [exprsep] , exprseps)
        else
          ([], exprsep :: exprseps) in
      ({ exprs with Ast_node.ast_desc=exprs_desc1;},
       { exprs with Ast_node.ast_desc=exprs_desc2;})
;;

(* splits a list of exprs: gather the leading comments
 * then an expression then the rest
 *)

let rec exprs_list_split flag co assign rest exprs_list =
  match exprs_list with
  | [] -> (co,assign,rest)
  | x :: xs ->
      if flag && (exprs_are_comments x) then
        exprs_list_split flag (x::co) assign rest xs
      else
        (* first expression which is not a comment *)
        let (assign,y) = exprs_split x in
        (co, [assign] , (if y.Ast_node.ast_desc =[] then xs else y :: xs))
;;

(* UTILITY 2 *)

(* get or set the opt_list part of a Function body *)

let function_get_body_opt_list f =
  match f.Ast_node.ast_desc with
  | FunctionNoRet(_, {Ast_node.ast_desc= Body(_, opt_list,_ );_}) -> opt_list
  | FunctionNoRet(_, {Ast_node.ast_desc= SimpleBody ( opt_list,_);_}) -> opt_list
  | Function (_,_ ,  {Ast_node.ast_desc= Body(_, opt_list,_);_}) -> opt_list
  | Function (_,_ ,  {Ast_node.ast_desc= SimpleBody( opt_list,_);_} ) -> opt_list
;;

let function_set_body_opt_list f opt_list_desc =
  let body_set_body_opt_list body opt_list_desc =
    match body.Ast_node.ast_desc with
    | Body(plist, opt_list, endfun ) ->
        (change_ast_desc body
           (Body(plist,(change_ast_desc opt_list opt_list_desc), endfun )))
    | SimpleBody( opt_list, endfun) ->
        (change_ast_desc body
           (SimpleBody((change_ast_desc opt_list opt_list_desc), endfun )))
  in
  match f.Ast_node.ast_desc with
  | FunctionNoRet(id, body ) ->
      (change_ast_desc f
         (FunctionNoRet(id,body_set_body_opt_list body opt_list_desc)))
  | Function (rlist,id ,  body) ->
      (change_ast_desc f
         (Function(rlist,id, body_set_body_opt_list body opt_list_desc)))
;;

(* check that a exprsep if a Exprsep(Command(MFunction(x))) *)

let exprsep_is_mfunction exprsep =
  match exprsep.Ast_node.ast_desc with
  | Exprsep(e,_ ) ->
      (match e.Ast_node.ast_desc with
      | Command({Ast_node.ast_desc= MFunction(_ );_}) -> true
      | _ -> false )
;;

(* get x in Exprsep(Command(MFunction(x))) *)

let exprsep_get_mfunction exprsep =
  if not (exprsep_is_mfunction exprsep) then None else
    match exprsep.Ast_node.ast_desc with
    | Exprsep(node1,_) ->
        ( match node1.Ast_node.ast_desc with
        | Command(node2) ->
            ( match node2.Ast_node.ast_desc with
            | MFunction x -> Some x
            | _ -> None)
        | _ -> None)
;;

(* set x in Exprsep(Command(MFunction(x))) *)

let exprsep_set_mfunction mfun exprsep =
  match exprsep.Ast_node.ast_desc with
  | Exprsep(node1,sep) ->
      ( match node1.Ast_node.ast_desc with
      | Command(node2) ->
          ( match node2.Ast_node.ast_desc with
          | MFunction(x) ->
              let new_node2 =
        {node2 with Ast_node.ast_desc=
         MFunction ({ x with Ast_node.ast_desc=mfun;});} in
              let new_node1 =
        {node1 with Ast_node.ast_desc= Command(new_node2);} in
              Some ({exprsep with Ast_node.ast_desc=
             Exprsep( new_node1, sep)})
          | _ -> None )
      | _ -> None)
;;

(* take a list of exprsep and returns a list of exprsep and an optional exprsep
 * the new list of the sublist without exprsep of function kind and the optional
 * exprsep is a function
 *)

let rec fct_extract_exprsep_list exprsep_list =
  match exprsep_list with
  | [] -> ([],None)
  | elt :: elts ->
      if exprsep_is_mfunction elt then
        let (a,_) =  fct_extract_exprsep_list  elts in
        ( a, Some elt)
      else
        let (a,b) =  fct_extract_exprsep_list  elts in
        (elt :: a, b)
;;

(* recoit une liste de exprs et renvoit deux listes de exprs *)

let rec exprs_extract exprs_list =
  match exprs_list with
  | [] ->  ([],None )
  | elt::elts ->
      let (a,b)= fct_extract_exprsep_list elt.Ast_node.ast_desc in
      match b with
      | Some x ->
          ([{elt with Ast_node.ast_desc=a;}], Some x )
      | None ->
          let (c,d) = (exprs_extract elts) in
          ({elt with Ast_node.ast_desc=a;} :: c,d)
;;

let fct_extract_from_fun exprsep =
  let mfun_opt = exprsep_get_mfunction exprsep in
  match mfun_opt with
  | None -> None
  | Some mfun ->
      let opt_list = function_get_body_opt_list mfun in
      let exprs_list = opt_list.Ast_node.ast_desc in
      let (new_exprs, exprsep_opt ) = exprs_extract exprs_list in
      let new_mfun = function_set_body_opt_list mfun new_exprs in
      let new_exprsep = exprsep_set_mfunction new_mfun.Ast_node.ast_desc exprsep in
      Some ( new_exprsep, exprsep_opt)
;;

(* recursively extract nested function *)

(*

let rec fct_extract exprs_list =
  let (a,b) = exprs_extract exprs_list in
  a @ (fct_extract_r [] b)

and fct_extract_r l fc =
  match fc with
  | None -> l
  | Some exprsep ->
      match fct_extract_from_fun exprsep with
      | None -> l
      | Some ( new_exprsep, None)  ->
          [new_exprsep]
      | Some ( new_exprsep, Some (_ ))   ->
          [new_exprsep]
;;
*)

(*
 Local Variables:
  compile-command: "cd ../..; make"
  End:
*)
