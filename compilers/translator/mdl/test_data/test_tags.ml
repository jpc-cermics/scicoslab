type tag_handler_stack_elem = {
  print_tags : bool;
  mark_open_tag : Format.tag -> string;
  mark_close_tag : Format.tag -> string;
  out_string : string -> int -> int -> unit;
  out_newline : unit -> unit;
}

and tag_handler_stack = tag_handler_stack_elem * tag_handler_stack_elem list
;;

let make_default_tag_handler out_string = {
  print_tags = false;
  mark_open_tag = (fun s -> "");
  mark_close_tag = (fun s -> "");
  out_string = out_string;
  out_newline = (fun () -> out_string "\n" 0 1);
}
;;

let get_current_tag_handler () =
  let (out_string, _, out_newline, _) =
    Format.get_all_formatter_output_functions () in
  let tf =
    Format.get_formatter_tag_functions () in
  {
    print_tags = Format.get_mark_tags ();
    mark_open_tag = tf.Format.mark_open_tag;
    mark_close_tag = tf.Format.mark_close_tag;
    out_string = out_string;
    out_newline = out_newline;
  }
;;

let install_tag_handler th =
  Format.set_print_tags th.print_tags;

  let tf = Format.get_formatter_tag_functions () in

  Format.set_formatter_tag_functions
    { tf with
      Format.mark_open_tag = th.mark_open_tag;
      Format.mark_close_tag = th.mark_close_tag;
    };
  let (_out_string, out_flush, _out_newline, out_spaces) =
    Format.get_all_formatter_output_functions () in
  Format.set_all_formatter_output_functions
    th.out_string out_flush th.out_newline out_spaces;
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

let tag_handlers_stack = ref (get_current_tag_handler (), []);;

let top_tag_handler =
  (fun () -> head_th !tag_handlers_stack)
;;

let push_current_tag_handler =
  (fun () ->
    let th = get_current_tag_handler () in
    tag_handlers_stack := cons_th th !tag_handlers_stack;
  )
;;

let push_tag_handler =
  (fun th ->
    push_current_tag_handler ();
    install_tag_handler th;
  )
;;

let pop_tag_handler =
  (fun () ->
    let th = top_tag_handler () in
    tag_handlers_stack := tail_th !tag_handlers_stack;
    install_tag_handler th;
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

let make_regular_mark_close_tag mark_close_tag = function
  | "m" | "n" as tag ->
    prerr_endline (Printf.sprintf "Tag %s has been closed" tag);
    pop_tag_handler ();
    ""
  | t -> mark_close_tag t
;;

let make_matlab_mark_close_tag = make_regular_mark_close_tag;;

let rec make_regular_tag_handler () =

  let th = get_current_tag_handler () in
  { th with
    print_tags = true;
    mark_open_tag = make_regular_mark_open_tag th.mark_open_tag;
    mark_close_tag = make_regular_mark_close_tag th.mark_close_tag;
    out_newline = make_regular_out_newline th.out_string;
  }

and make_regular_mark_open_tag mark_open_tag = function
  | "m" | "" as tag ->
prerr_endline (Printf.sprintf "Tag %s has been open" tag);
    push_tag_handler (make_matlab_tag_handler ());
    ""
  | "n" ->
    push_tag_handler (make_regular_tag_handler ());
    ""
  | t ->
    mark_open_tag t

and make_matlab_tag_handler () =

  let th = get_current_tag_handler () in
  { th with
    print_tags = true;
    mark_open_tag = make_matlab_mark_open_tag th.mark_open_tag;
    mark_close_tag = make_matlab_mark_close_tag th.mark_close_tag;
    out_newline = make_matlab_out_newline th.out_string;
  }

and make_matlab_mark_open_tag mark_open_tag = function
  | "m" | "" as tag ->
prerr_endline (Printf.sprintf "Tag %s has been open" tag);
    push_tag_handler (make_matlab_tag_handler ());
    ""
  | "n" ->
    push_tag_handler (make_regular_tag_handler ());
    ""
  | t ->
    mark_open_tag t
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
Format.set_tags true;;
Format.set_mark_tags false;;
Format.set_mark_tags true;;

push_tag_handler (make_matlab_tag_handler ());;

Format.printf
  "@[<v>\
     @{<m>\
       @[<v>\
         Starting dotdotdot@ toto@ %s@ titi@ end@ \
       @]\
     @}%s@ \
     Fin de la boîte verticale top level\
   @]\
   @."
  "Inside matlab dot dot dot"
  "Outside of matlab dot dot dot"
;;

