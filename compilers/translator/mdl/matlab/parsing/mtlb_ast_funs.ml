(* ****************** *)

open Mtlb_ast;;
 
(* test if an Exprsep is an assign *) 

let rec get_assign = function 
    Expression(AssignExpr(assign)) -> [assign]  (* attention un assign peut-etre un assign étendu *)
  | Expression(SimpleExpr(ColonExpr([PrimaryExpr(PexpExpression(expression))]))) 
    ->  get_assign(Expression(expression))
  | _ -> []

(* test if an Exprsep is an expression *) 

let rec get_expr = function 
    Expression(SimpleExpr(expr)) -> [Expression(SimpleExpr(expr))]
  | _ -> []
	
(* test if an Exprsep is an assign followed bycomments *) 

let rec exprseps_are_comments = function 
    [] -> true
  | Exprsep(Pcomments(_),_)::exprseps -> exprseps_are_comments(exprseps)
  | Exprsep(Dcomments(_),_)::exprseps -> exprseps_are_comments(exprseps)
  | _  -> false 
	
(* splits an exprseps_split in two expseps 
 * the first one contains an expseps starting with assign and followed by possible comments 
 * the second one contains exprseps which are not assign ops 
 *)

let exprseps_assign_split = function 
    [] -> ([],[])
  | Exprsep(x,y):: exprseps -> 
      let new_assign = (get_assign x) in 
      if new_assign<>[] then 
	let new_exprsep = (Exprsep(Expression(AssignExpr(List.hd new_assign)),y)) in 
	if exprseps_are_comments(exprseps) then
	  (new_exprsep:: exprseps,[])
	else
	  ([new_exprsep],exprseps)
      else
	([],Exprsep(x,y):: exprseps)
	  
(* splits a list of exprseps: gather the leading comments 
 * then an assign then the rest *)

let rec exprseps_list_assign_split flag co assign rest = function 
    [] -> (co,assign,rest)
  | x::xs -> 
      if flag & (exprseps_are_comments x) then 
	exprseps_list_assign_split flag (x::co) assign rest xs
      else
	(* first expression which is not a comment *) 
	let (assign,y) = exprseps_assign_split x in 
	(co, assign, (if y=[] then xs else y::xs))

(* splits an exprseps_split in two expseps 
 * the first one contains an expseps starting with an expression and followed by possible comments 
 * the second one contains the rest 
 *)
	  
let exprseps_expr_split = function 
    [] -> ([],[])
  | Exprsep(x,y):: exprseps -> 
      let new_expr = (get_expr x) in 
      if new_expr<>[] then 
	let new_exprsep = (Exprsep(List.hd new_expr,y)) in 
	if exprseps_are_comments(exprseps) then
	  (new_exprsep:: exprseps,[])
	else
	  ([new_exprsep],exprseps)
      else
	([],Exprsep(x,y):: exprseps)

(* splits a list of exprseps: gather the leading comments 
 * then an expression then the rest *)

let rec exprseps_list_expr_split flag co assign rest = function 
    [] -> (co,assign,rest)
  | x::xs -> 
      if flag & (exprseps_are_comments x) then 
	exprseps_list_expr_split flag (x::co) assign rest xs
      else
	(* first expression which is not a comment *) 
	let (assign,y) = exprseps_expr_split x in 
	(co, assign, (if y=[] then xs else y::xs))







	
	  

   
   
   
   
   
   



       
	





	
