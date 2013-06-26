type tag_handler_stack_elem = {
  print_tags : bool;
  mark_tags : bool;
  tag_functions : Format.formatter_tag_functions;
  out_functions : Format.formatter_out_functions;
}

and tag_handler_stack = tag_handler_stack_elem * tag_handler_stack_elem list
;;

let default_tag_handler out_string out_flush = {
  print_tags = false;
  mark_tags = false;
  tag_functions = {
     Format.mark_open_tag =
      (fun t -> Printf.sprintf "<%s>" t);
     Format.mark_close_tag =
      (fun t -> Printf.sprintf "</%s>" t);
     Format.print_open_tag = ignore;
     Format.print_close_tag = ignore;
  };
  out_functions = {
    out_string = out_string;
    out_flush = out_flush;
    out_newline =
      (fun () -> out_string "\n" 0 1);
    out_spaces =
      (fun n -> out_string (String.make n ' ') 0 n);
  };
}
;;

let get_current_tag_handler () = {
  print_tags = Format.get_print_tags ();
  mark_tags = Format.get_mark_tags ();
  tag_functions = Format.get_formatter_tag_functions ();
  out_functions = Format.get_formatter_out_functions ();
}
;;

let install_tag_handler th =
  Format.set_print_tags th.print_tags;
  Format.set_mark_tags th.mark_tags;
  Format.set_formatter_tag_functions th.tag_functions;
  Format.set_formatter_out_functions th.out_functions;
;;

let cons_th th (th0, ths) = (th, th0 :: ths);;
let head_th (th, _) = th;;
let tail_th (_, tl as ths) =
  match tl with
  | [] -> ths
  | th :: ths -> th, ths
;;

let tl_ths (_, tl) =
  match tl with
  | [] -> invalid_arg "Format: tl_ths of an empty tag hangler stack"
  | th :: ths -> th, ths
;;

let push_current_tag_handler, push_tag_handler,
    pop_tag_handler, top_tag_handler =

  let tag_handlers_stack = ref (default_tag_handler, []) in

  (fun () ->
    let th = get_current_tag_handler () in
    tag_handlers_stack := cons_th th !tag_handlers_stack;
  ),
  (fun th ->
    tag_handlers_stack := cons_th th !tag_handlers_stack;
    install_tag_handler th;
  ),
  (fun () ->
    let th = top_tag_handler () in
    tag_handlers_stack := tail_th !tag_handlers_stack;
    install_tag_handler th;
  ),
  (fun () ->
    head_th !tag_handlers_stack
  )
;;

(*
let set_regular_out_newline () =
  let out_funs = Format.get_formatter_out_functions () in
  Format.set_formatter_out_functions
    { out_funs with Format.out_newline = regular_out_newline out_funs; }
;;
*)

let make_regular_out_newline out_string =
  (fun () -> out_string "\n" 0 1)
;;

let make_matlab_out_newline out_string =
  (fun () -> out_string " ...\n" 0 5)
;;

let make_regular_print_close_tag print_close_tag = function
  | "m" | "n" -> pop_tag_handler ()
  | t -> print_close_tag t
;;

let make_matlab_print_close_tag = make_regular_print_close_tag;;

let rec make_regular_tag_handler () =

  let th = get_current_tag_handler () in
  { th with
    print_tags = true;
    out_functions = {
      th.out_functions with
      Format.out_newline =
        make_regular_out_newline th.out_functions.out_string;
    };
    tag_functions = {
      th.tag_functions with
      Format.print_open_tag =
        make_regular_print_open_tag
          th.tag_functions.Format.print_open_tag;
      Format.print_close_tag =
        make_regular_print_close_tag th.tag_functions.Format.print_close_tag;
    };
  }

and make_regular_print_open_tag print_open_tag = function
  | "m" ->
    push_tag_handler (make_matlab_tag_handler ());
  | "n" ->
    push_tag_handler (make_regular_tag_handler ());
  | t ->
    print_open_tag t

and make_matlab_tag_handler () =

  let th = get_current_tag_handler () in
  { th with
    print_tags = true;
    out_functions = {
      th.out_functions with
      Format.out_newline =
        make_matlab_out_newline th.out_functions.out_string;
    };
    tag_functions = {
      th.tag_functions with
      Format.print_open_tag =
        make_matlab_print_open_tag
          th.tag_functions.Format.print_open_tag;
      Format.print_close_tag =
        make_matlab_print_close_tag th.tag_functions.Format.print_close_tag;
    };
  }

and make_matlab_print_open_tag print_open_tag = function
  | "m" ->
    push_tag_handler (make_matlab_tag_handler ());
  | "n" ->
    push_tag_handler (make_regular_tag_handler ());
  | t ->
    print_open_tag t
;;

(*
let set_matlab_tag_handler () =
  push_current_tag_handler ();
  let th = top_tag_handler () in
  set_tag_handler (make_matlab_tag_handler th);
;;

let set_matlab_out_newline () =
  let out_funs = Format.get_formatter_out_functions () in
  Format.set_formatter_out_functions
    { out_funs with
      Format.out_newline =
        make_matlab_out_newline out_funs.Format.out_newline; }
;;
*)

