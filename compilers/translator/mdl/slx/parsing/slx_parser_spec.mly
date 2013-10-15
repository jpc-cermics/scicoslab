%{
(***********************************************************************)
(*                                                                     *)
(*                        Simport                                      *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2010 INRIA                                               *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id: mdl_parser.mly 6062 2013-09-29 20:02:17Z weis $ *)

open Mdl_ast;;
open Mdl_ast_functions;;
open Mdl_parse_error;;

let while_parsing construct =
  Printf.sprintf "while parsing %s" construct
;;

(* Error notification helpers *)
let not_an_integer loc s reason =
  raise (Error (loc, Not_an_integer (s, reason)))
;;

let wrong_integer loc s reason =
  raise (Error (loc, Wrong_integer (s, reason)))
;;

let not_a_boolean loc s reason =
  raise (Error (loc, Not_a_boolean (s, reason)))
;;

let duplicated_defaults_section loc s =
  raise (Error (loc, Duplicated_defaults_section s))
;;

let error loc because =
  raise (Error (loc, because))
;;

(* Basic construction functions *)
let make_int construct loc s =
  try
    int_of_string s
  with
  | Failure _ ->
    let reason = while_parsing construct in
    not_an_integer loc s reason
;;

let natural_of_mdl_string loc s =
  try
    let n = int_of_string s in
    if n >= 0 then n else
    let reason = "waiting for a natural number" in
    wrong_integer loc s reason
  with
  | Failure _ ->
    let reason = "not a natural number" in
    wrong_integer loc s reason
;;

let bool_of_mdl_string loc s =
  match s with
  | "on" -> true
  | "off" -> false
  | s ->
    let reason = "should be \"on\" or \"off\"" in
    not_a_boolean loc s reason
;;

let make_natural = natural_of_mdl_string;;


let make_object_id loc s =
  try
    let id = int_of_string s in
    if id >= 1 then id else
    let reason = "an object identifier is strictly positive" in
    wrong_integer loc s reason
  with
  | Failure _ ->
    let reason = while_parsing "an object identifier" in
    wrong_integer loc s reason
;;

let make_vendor = function
  | "Simulink" -> Simulink
  | "Scicos" -> Scicos
  | s -> Ui s
;;

let make_vendor_binding vendor config_name vendor_items =
  {
    vendor_name = make_vendor vendor;
    config_name = config_name;
    vendor_items = vendor_items;
  }
;;

let make_object_description items =

  let rec classify accu = function
    | idopt, classopt, propopt, [] -> idopt, classopt, propopt, List.rev accu
    | idopt, classopt, propopt,
      Object_vendor_binding (Vendor_object_id id) :: items ->
      if idopt <> None then
        Say.fatal_error "object id multiply defined" else
      classify accu (Some id, classopt, propopt, items)
    | idopt, classopt, propopt,
      Object_vendor_binding (Vendor_classname class_name) :: items ->
      if classopt <> None then
        Say.fatal_error "object class name multiply defined" else
      classify accu (idopt, Some class_name, propopt, items)
    | idopt, classopt, propopt,
      Object_vendor_binding (Vendor_propname propname) :: items ->
      if propopt <> None then
        Say.fatal_error "object prop name multiply defined" else
      classify accu (idopt, classopt, Some propname, items)
    | idopt, classopt, propopt,
      (Object_vendor_binding (Vendor_backupclass _) |
       Object_vendor_binding (Vendor_binding _) as item) :: _items ->
      classify (item :: accu) (idopt, classopt, propopt, items)
    | idopt, classopt, propopt,
      (Object_item _ | Object_binding _ |
      Object_array _ | Object_type _ | Object_name _ as item) :: items ->
      classify (item :: accu) (idopt, classopt, propopt, items) in

  match classify [] (None, None, None, items) with
  | Some object_id, class_name_opt, propname_opt, items ->
    {
      object_id = object_id;
      object_classname = class_name_opt;
      object_propname = propname_opt;
      object_items = items;
    }
  | None, _, _, _items ->
    Say.fatal_error "object without object id"
;;

let make_mdl_location loc ints =
  let construct = "a location" in
  List.map (make_int construct loc) ints
;;

let make_integer_matrix loc =
(* FIXME: matrices are rectangular!*)

  let construct = "an integer matrix" in

  let mk_integer s = make_int construct loc s in

  let make_integer = function
    | Int s -> mk_integer s
    | Float s ->
      let reason = while_parsing construct in
      not_an_integer loc s reason
    | Bool _ | String _ | Mdl_string _ ->
      let reason = while_parsing construct in
      not_an_integer loc "not a number" reason in

  let make_integer_vector = function
  | Value_simple _ | Value_ident _ | Value_bindings _ | Value_matrix _ ->
    assert false
  | Value_vector v -> Array.of_list (List.map make_integer v) in

  function
  | Value_simple _ | Value_ident _ | Value_bindings _ ->
    assert false
  | Value_vector _ as vect ->
    Array.of_list [make_integer_vector vect]
  | Value_matrix a ->
    Array.of_list (List.map make_integer_vector a)
;;

let make_integer_matrix_from_string loc =

  let construct = "an integer matrix" in

  let scan_line ib =
    let rec loop accu =
      Scanf.bscanf ib " %0c" (function
      | ',' -> Scanf.bscanf ib "%c " (fun _ -> loop accu)
      | '0'..'9' | '-' | '+' ->
        Scanf.bscanf ib " %i " (fun i -> loop (i :: accu))
      | _ -> Array.of_list (List.rev accu)) in
    loop [] in

  let scan_lines ib =
    let rec loop accu =
      Scanf.bscanf ib " %0c" (function
      | ';' -> Scanf.bscanf ib "%c " (fun _ -> loop accu)
      | '0'..'9' | '-' | '+' ->
        Scanf.bscanf ib " %r " scan_line (fun l -> loop (l :: accu))
      | _ -> Array.of_list (List.rev accu)) in
    loop [] in

  fun s ->
  let ib = Scanf.Scanning.from_string s in
  try Scanf.bscanf ib "[ %r ]" scan_lines (fun lines -> lines) with
  | _ ->
    let because = Invalid_string_specification (s, construct) in
    error loc because
;;

let make_matdata_section_item loc nr rs =
  let construct = "a matdata section" in
  let nr = make_int construct loc nr in
  { matdata_num_records = nr; matdata_records = rs; }
;;

let make_block_interface btype bstype bsblock bports biparams = {
  block_interface_type = btype;
  block_interface_source_type = bstype;
  block_interface_source_block = bsblock;
  block_interface_ports_description = bports;
  block_interface_parameters = biparams;
}
;;

type defaults_section =
  | Block_graphical_defaults_section of block_graphical_default list
  | Block_parameter_defaults_section of block_parameter_defaults list
  | Annotation_graphical_defaults_section of annotation_graphical_default list
  | Line_graphical_defaults_section of line_graphical_default list
  | Mask_graphical_defaults_section of mask_graphical_default list
  | Mask_parameter_defaults_section of mask_parameter_default list
;;

let make_model loc mn csp mcl mcss _cgl wsl dsl ss =
  let init_model = {
    model_name = mn;
    configuration_set_parameters = csp;
    model_configurations = mcl;
    model_configuration_set_section = mcss;
    workspace_section = wsl;
    block_graphical_defaults_section = [];
    block_parameter_defaults_section = [];
    annotation_graphical_defaults_section = [];
    line_graphical_defaults_section = [];
    mask_graphical_defaults_section = [];
    mask_parameter_defaults_section = [];
    system_section = ss;
  } in
  let rec loop accu = function
    | Block_graphical_defaults_section l :: defaults ->
      if accu.block_graphical_defaults_section = [] then
        loop {accu with block_graphical_defaults_section = l} defaults else
      duplicated_defaults_section loc "block_graphical_defaults_section"
    | Block_parameter_defaults_section l :: defaults ->
      if accu.block_parameter_defaults_section = [] then
        loop {accu with block_parameter_defaults_section = l} defaults else
      duplicated_defaults_section loc "block_parameter_defaults_section"
    | Annotation_graphical_defaults_section l :: defaults ->
      if accu.annotation_graphical_defaults_section = [] then
        loop {accu with annotation_graphical_defaults_section = l} defaults else
      duplicated_defaults_section loc "annotation_graphical_defaults_section"
    | Line_graphical_defaults_section l :: defaults ->
      if accu.line_graphical_defaults_section = [] then
        loop {accu with line_graphical_defaults_section = l} defaults else
      duplicated_defaults_section loc "line_graphical_defaults_section"
    | Mask_graphical_defaults_section l :: defaults ->
      if accu.mask_graphical_defaults_section = [] then
        loop {accu with mask_graphical_defaults_section = l} defaults else
      duplicated_defaults_section loc "mask_graphical_defaults_section"
    | Mask_parameter_defaults_section l :: defaults ->
      if accu.mask_parameter_defaults_section = [] then
        loop {accu with mask_parameter_defaults_section = l} defaults else
      duplicated_defaults_section loc "mask_parameter_defaults_section"
    | [] -> accu in
  loop init_model dsl
;;

let make_library = make_model;;

let make_interface iname bls = {
    interface_name = iname;
    block_interfaces = bls;
}
;;

let mk_connect_type loc = function
  | "DEST_SRC" -> Dest_src
  | "DEST_DEST" -> Dest_dest
  | "SRC_DEST" -> Src_dest
  | "SRC_SRC" -> Src_src
  | s -> error loc (Unknown_connect_type s)
;;

let mk_line_type loc = function
  | "Connection" -> Connection
  | s -> error loc (Unknown_line_type s)
;;

let mk_horizontal_alignment loc = function
  | "center" -> Alignment_Center
  | "left" -> Alignment_Left
  | "right" -> Alignment_Right
  | s ->  error loc (Unknown_alignment s)
;;

let mk_vertical_alignment loc = function
  | "top" -> Alignment_Top
  | "middle" -> Alignment_Middle
  | "bottom" -> Alignment_Bottom
  | s -> error loc (Unknown_alignment s)
;;

let mk_array_type _loc = function
  | "Cell" -> Cell
  | "Handle" -> Handle
  | "Struct" -> Struct
  | s -> Array_type s
;;

let mk_block_type_from_string_spec loc = function
  | "Interpolation_n-D" -> Mdl_block_types.Interpolation_n_D
  | "Lookup_n-D" -> Mdl_block_types.Lookup_n_D
  | "M-S-Function" -> Mdl_block_types.M_S_Function
  | "S-Function" -> Mdl_block_types.S_Function
  | s -> error loc (Unknown_block_type s)
;;

%}

%token EOF

%token <string> VERSION_INFO
%token <string> CDATA
%token <string> COMMENT
%token <string> SPACE
%token <string * string> PI

%token XML_DECL_START
%token XML_DECL_END
%token <string> ENCODING_DECL
%token <string> SDD_DECL
%token <string> NDATA_DECL
%token <string * string> DOC_TYPE_DECL

%token <string> IDENT /* Lower/Upper case ident (e.g. x, cos, X, or xY) */

/* Basic constants */

/* Keywords */
token EQ

/* Precedences and associativities. */

%start document
%type <Mdl_ast.document> document
%%

document : prolog element misc_star
  {
    XML_document {
      prolog = $1;
      element = $2;
      misc_star = $3;
    }
  }
;

/* Prolog */
prolog : xml_decl_opt misc_star doc_type_decl_opt
  {
    XML_prolog {
      xml_decl = $1;
      xml_misc_star = $2;
      xml_doc_type_decl = $3;
    }
  }
;

xml_decl_opt :
 | { None }
 | xml_decl { Some $1 }
;

xml_decl : XML_DECL_START VERSION_INFO encoding_decl_opt sd_decl_opt space_opt XML_DECL_END
  { Xml_decl
      {
        version_info = $2;
        encoding_decl = $3;
        sd_decl = $4;
        space_opt = $5;
      }
  }
;

encoding_decl_opt :
 | { None }
 | ENCODING_DECL { Some $1 }
;

sd_decl_opt :
 | { None }
 | SD_DECL { Some $1 }
;

space_opt :
 | { None }
 | SPACE { Some $1 }
;

doc_type_decl_opt :
 | { None }
 | doc_type_decl_misc_star { Some $1 }
;

doc_type_decl_misc_star :
  doctypedecl misc_star { $1, $2 }
;

doc_type_decl :
  '<!DOCTYPE' Space Name (Space ExternalID)? Space? ('[' intSubset ']' Space?)? '>'
;

/* Element */
element =
;

/* Misc* */
/* [27] */
misc :
  | COMMENT { $1 }
  | PI    { $1 }
  | SPACE { $1 }
;

misc_star =
  | { [] }
  | misc misc_star { $1 :: $2 }
;


/*

 Local Variables:
  compile-command: "cd ../..; make"
  End:

*/

[31]
extSubsetDecl ::=
  (markupdecl | conditionalSect | DeclSep)*

[61]
conditionalSect ::= includeSect | ignoreSect
[62]
includeSect ::=
  "<![" Space? "INCLUDE" Space? '[' extSubsetDecl "]]>"
[VC: Proper Conditional Section/PE Nesting]
[63]
ignoreSect ::= "<![" Space? "IGNORE" Space? '[' ignoreSectContents* "]]>"
[VC: Proper Conditional Section/PE Nesting]
[64]
ignoreSectContents ::= Ignore ("<![" ignoreSectContents "]]>" Ignore)*
[65]
Ignore ::= Char* - (Char* ("<![" | "]]>") Char*)
