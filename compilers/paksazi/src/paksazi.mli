type blks = {
  typ : string;
  insz : int;
  outsz : int;
  clkinsz : int;
  clkoutsz : int;
  depu_ : int array;
}
type data = {
  mutable blks : blks list;
  mutable connect : int array list;
  mutable clkconnect : int array list;
}
val paksazi_close_out : out_channel -> unit
val read_blk : Scanf.Scanning.in_channel -> 'a -> blks list
val read_conn : Scanf.Scanning.in_channel -> 'a -> int array list
val read_data : Scanf.Scanning.in_channel -> data -> data
exception AlgebraicLoop
type port = { blk : int; prt : int; }
module Orderedports : sig type t = port val compare : port -> port -> int end
module SetOrderedports :
  sig
    type elt = Orderedports.t
    type t
    val empty : t
    val is_empty : t -> bool
    val mem : elt -> t -> bool
    val add : elt -> t -> t
    val singleton : elt -> t
    val remove : elt -> t -> t
    val union : t -> t -> t
    val inter : t -> t -> t
    val disjoint : t -> t -> bool
    val diff : t -> t -> t
    val compare : t -> t -> int
    val equal : t -> t -> bool
    val subset : t -> t -> bool
    val iter : (elt -> unit) -> t -> unit
    val map : (elt -> elt) -> t -> t
    val fold : (elt -> 'a -> 'a) -> t -> 'a -> 'a
    val for_all : (elt -> bool) -> t -> bool
    val exists : (elt -> bool) -> t -> bool
    val filter : (elt -> bool) -> t -> t
    (*  val filter_map : (elt -> elt option) -> t -> t *)
    val partition : (elt -> bool) -> t -> t * t
    val cardinal : t -> int
    val elements : t -> elt list
    val min_elt : t -> elt
    val min_elt_opt : t -> elt option
    val max_elt : t -> elt
    val max_elt_opt : t -> elt option
    val choose : t -> elt
    val choose_opt : t -> elt option
    val split : elt -> t -> t * bool * t
    val find : elt -> t -> elt
    val find_opt : elt -> t -> elt option
    val find_first : (elt -> bool) -> t -> elt
    val find_first_opt : (elt -> bool) -> t -> elt option
    val find_last : (elt -> bool) -> t -> elt
    val find_last_opt : (elt -> bool) -> t -> elt option
    val of_list : elt list -> t
    val to_seq_from : elt -> t -> elt Seq.t
    val to_seq : t -> elt Seq.t
    (*   val to_rev_seq : t -> elt Seq.t  *)
    val add_seq : elt Seq.t -> t -> t
    val of_seq : elt Seq.t -> t
  end
module Orderedblocks : sig type t = int val compare : int -> int -> int end
module SetOrderedblocks :
  sig
    type elt = Orderedblocks.t
    type t
    val empty : t
    val is_empty : t -> bool
    val mem : elt -> t -> bool
    val add : elt -> t -> t
    val singleton : elt -> t
    val remove : elt -> t -> t
    val union : t -> t -> t
    val inter : t -> t -> t
    val disjoint : t -> t -> bool
    val diff : t -> t -> t
    val compare : t -> t -> int
    val equal : t -> t -> bool
    val subset : t -> t -> bool
    val iter : (elt -> unit) -> t -> unit
    val map : (elt -> elt) -> t -> t
    val fold : (elt -> 'a -> 'a) -> t -> 'a -> 'a
    val for_all : (elt -> bool) -> t -> bool
    val exists : (elt -> bool) -> t -> bool
    val filter : (elt -> bool) -> t -> t
    (*  val filter_map : (elt -> elt option) -> t -> t *)
    val partition : (elt -> bool) -> t -> t * t
    val cardinal : t -> int
    val elements : t -> elt list
    val min_elt : t -> elt
    val min_elt_opt : t -> elt option
    val max_elt : t -> elt
    val max_elt_opt : t -> elt option
    val choose : t -> elt
    val choose_opt : t -> elt option
    val split : elt -> t -> t * bool * t
    val find : elt -> t -> elt
    val find_opt : elt -> t -> elt option
    val find_first : (elt -> bool) -> t -> elt
    val find_first_opt : (elt -> bool) -> t -> elt option
    val find_last : (elt -> bool) -> t -> elt
    val find_last_opt : (elt -> bool) -> t -> elt option
    val of_list : elt list -> t
    val to_seq_from : elt -> t -> elt Seq.t
    val to_seq : t -> elt Seq.t
    (*  val to_rev_seq : t -> elt Seq.t  *)
    val add_seq : elt Seq.t -> t -> t
    val of_seq : elt Seq.t -> t
  end
type block = {
  block_typ : string;
  number : int;
  orig_number : int;
  mutable reg_ins : SetOrderedports.t array;
  mutable reg_outs : SetOrderedports.t array;
  mutable ev_ins : SetOrderedports.t array;
  mutable ev_outs : SetOrderedports.t array;
  depu : int array;
  mutable typx : bool;
  mutable typz : bool;
  inher : bool;
  const : bool;
  mutable continuous : bool;
  mutable critical : bool;
  mutable is_primary : int;
  mutable is_active : int;
  mutable weak_prev_nodes : block list;
  mutable strong_prev_nodes : block list;
  mutable root : block;
  mutable index : int;
  mutable in_component : bool;
  mutable not_visited : bool;
}
val make_port : int -> int -> port
val create_inports : int -> int array list -> int -> SetOrderedports.t list
val create_outports : int -> int array list -> int -> SetOrderedports.t list
val is_0activated : int array list -> int -> bool
val create_clkinports :
  blks -> int array list -> int -> SetOrderedports.t array
val blkinit : block
val init_blk_tbl : data -> (int, block) Hashtbl.t -> unit
val add_ports : int -> int -> port list -> port list
val get_allclocks : (int, block) Hashtbl.t -> port list
val get_clocks : (int, block) Hashtbl.t -> port list
val add_evouts : (int, block) Hashtbl.t -> port -> SetOrderedports.t -> unit
val add_evins :
  (int, block) Hashtbl.t -> SetOrderedports.t -> SetOrderedports.elt -> unit
val print_portset : SetOrderedports.t -> string
val print_blockset : SetOrderedblocks.t -> string
val remove_link : block -> int -> block -> int -> unit
val add_link : block -> int -> block -> int -> unit
val add_reglink : block -> int -> block -> int -> unit
val get_activating_ports : block -> SetOrderedports.t
val prtset_to_blkset : SetOrderedports.t -> SetOrderedblocks.t
val get_activating_blocks : block -> SetOrderedblocks.t
val comp_iord : (int, block) Hashtbl.t -> unit
val pak_ersi : (int, block) Hashtbl.t -> unit
val print_list_ports : out_channel -> port list -> string -> unit
val print_list_blocks : int list -> string -> string
val sci_print_file_error : int list -> string -> string -> 'a
val test_alg_loop : (SetOrderedblocks.elt, block) Hashtbl.t -> unit
val find_sblocks :
  (SetOrderedblocks.elt, block) Hashtbl.t -> SetOrderedblocks.t
val print_blockinfo : (int, block) Hashtbl.t -> int -> string
val print_blocks_info : (int, block) Hashtbl.t -> string -> unit
val modify_links :
  (int, block) Hashtbl.t -> block -> SetOrderedports.t -> unit
val upEvent : (int, block) Hashtbl.t -> block -> bool
val upEvents :
  (SetOrderedblocks.elt, block) Hashtbl.t ->
  SetOrderedblocks.t -> bool -> bool
val upAllEvents : (SetOrderedblocks.elt, block) Hashtbl.t -> unit
val get_primary : (int, block) Hashtbl.t -> port -> SetOrderedblocks.t
val get_event_activates_ports : block -> SetOrderedports.t
val get_event_activates : block -> SetOrderedblocks.t
val block_initialise :
  (SetOrderedblocks.elt, block) Hashtbl.t -> 'a -> block -> unit
val main_initialise : (SetOrderedblocks.elt, block) Hashtbl.t -> unit
val constr_prim_list :
  SetOrderedblocks.t -> (SetOrderedblocks.elt, 'a) Hashtbl.t -> 'a list
val initialise :
  int ref -> block list -> (SetOrderedblocks.elt, block) Hashtbl.t -> unit
val min : block -> block -> block
val gt : block -> block -> bool
val empty : 'a list ref -> bool
val push : 'a -> 'a list ref -> unit
val pop : 'a list ref -> 'a
val top : 'a list ref -> 'a
val pre_order :
  (SetOrderedblocks.elt, block) Hashtbl.t ->
  block list -> int ref -> string -> block list list
val duplicate : block -> (int, block) Hashtbl.t -> port -> block
val new_duplicate :
  block -> (int, block) Hashtbl.t -> SetOrderedports.t -> block
val update_diag :
  block ->
  block list -> (SetOrderedblocks.elt, block) Hashtbl.t -> port -> block
val block_list_to_num_list : block list -> int list
val ordonnance :
  (SetOrderedblocks.elt, block) Hashtbl.t ->
  SetOrderedports.elt -> int ref -> port list
val update_todo :
  (int, block) Hashtbl.t -> port list -> port list -> port list
val find_ext_cord : (int, block) Hashtbl.t -> SetOrderedports.t
val block_initialise2 :
  (SetOrderedblocks.elt, block) Hashtbl.t ->
  int -> SetOrderedblocks.elt -> unit
val print_block_set : SetOrderedblocks.t -> unit
val print_port_set : SetOrderedports.t -> unit
val get_ozord :
  (SetOrderedblocks.elt, block) Hashtbl.t ->
  SetOrderedblocks.t ->
  (port, port list) Hashtbl.t -> int ref -> port list * port list
val print_todo : port list -> unit
val paksazi :
  (SetOrderedblocks.elt, block) Hashtbl.t ->
  (SetOrderedports.elt, port list) Hashtbl.t
val is_critical : (int, block) Hashtbl.t -> 'a -> 'b -> port list -> bool
val get_critev :
  (SetOrderedblocks.elt, block) Hashtbl.t ->
  (port, port list) Hashtbl.t -> (port, bool) Hashtbl.t
val print_ordclki : port list -> port -> string
val print_critev : (port, bool) Hashtbl.t -> string
val print_typz : (int, block) Hashtbl.t -> string
val print_duplicate : ('a, block) Hashtbl.t -> string
val get_event_number : (int, block) Hashtbl.t -> (port, int) Hashtbl.t
val sci_print_ord :
  out_channel ->
  (port, port list) Hashtbl.t -> (int, block) Hashtbl.t -> unit
val sci_print_critev : ('a, bool) Hashtbl.t -> ('a, int) Hashtbl.t -> string
val sci_print_typz : (int, block) Hashtbl.t -> string
val sci_print_duplicate : ('a, block) Hashtbl.t -> string
val print_sci_file :
  (int, block) Hashtbl.t ->
  (port, port list) Hashtbl.t -> (port, bool) Hashtbl.t -> string -> unit
val main : unit -> unit
