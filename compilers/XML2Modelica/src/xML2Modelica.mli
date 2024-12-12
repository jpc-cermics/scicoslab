val sccs_id : string
val version : string
val output : string ref
val input : string ref
val init : bool ref
val check_filename : unit -> unit
val check_output : unit -> unit
val set_output : string -> unit
val set_input : string -> unit
val construct_output_filename : unit -> string
val parse_args : unit -> unit
val parse_XML :
  string -> (Lexing.lexbuf -> XMLParser.token) -> Lexing.lexbuf -> XMLTree.t
val run : unit -> unit
