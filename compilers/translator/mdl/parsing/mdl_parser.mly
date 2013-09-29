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

(* $Id$ *)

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

%token <string> IDENT /* Lower/Upper case ident (e.g. x, cos, X, or xY) */
%token <Mdl_block_types.block_type> BLOCKTYPENAME

/* Basic constants */
%token <string> FLOAT
%token <string> INT
%token <string> STRING
%token <string> VENDOR
%token <string * string list> MSTRING
%token <bool> BOOL

/* Nested symbols */
%token OPEN_PAREN
%token CLOSE_PAREN
%token OPEN_BRACKET
%token CLOSE_BRACKET
%token OPEN_BRACE
%token CLOSE_BRACE
%token COMMA
%token COLON
%token DOT
%token SEMICOLON

/* Keywords */
%token DOLLAR_BACKUPCLASS
%token DOLLAR_OBJECTID
%token DOLLAR_PROPNAME
%token DOLLAR_CLASSNAME
%token ANNOTATION
%token ANNOTATIONDEFAULTS
%token ARRAY
%token BACKGROUNDCOLOR
%token BLOCK
%token BLOCKDEFAULTS
%token BLOCKINTERFACES
%token BLOCKMIRROR
%token BLOCKPARAMETERDEFAULTS
%token BLOCKROTATION
%token BLOCKTYPE
%token BRANCH
%token CHART
%token CLICKFCN
%token CONNECTTYPE
%token CUSTOMPROPERTY
%token LDATA
%token UDATA
%token DATARECORD
%token DATATYPE
%token DIMENSION
%token DROPSHADOW
%token DSTBLOCK
%token DSTPORT
%token ENUMSTRPAIRS
%token ENABLE
%token ENABLEPORT
%token EVENT
%token FONTANGLE
%token FONTNAME
%token FONTSIZE
%token FONTWEIGHT
%token FOREGROUNDCOLOR
%token GRAPHICALINTERFACE
%token HORIZONTALALIGNMENT
%token INPORT
%token INTERPRETER
%token INSTANCE
%token JUNCTION
%token LABELS
%token LIBRARY
%token LINE
%token LINETYPE
%token LINEDEFAULTS
%token LIST
%token LISTTYPE
%token LOCATION
%token MACHINE
%token MASKDEFAULTS
%token MASKPARAMETERDEFAULTS
%token MATDATA
%token MATSTRUCT
%token MODEL
%token INTERFACENAME
%token NAME
%token NAMEPLACEMENT
%token NUMRECORDS
%token NUMROOTINPORTS
%token NUMROOTOUTPORTS
%token NUMROOTTRIGPORTS
%token OBJECT
%token ORIENTATION
%token OUTPORT
%token BLOCKINTERFACEPARAMETERS
%token POINTS
%token PORT
%token PORTNUMBER
%token PORTS
%token POSITION
%token PROPNAME
%token CONFIGSET
%token SHOWNAME
%token SID
%token SOURCEBLOCK
%token SOURCETYPE
%token SRCBLOCK
%token SRCPORT
%token STATE
%token STATEFLOW
%token STR
%token SYSTEM
%token TAG
%token TARGET
%token TEXMODE
%token TEXT
%token TRANSITION
%token TREATASATOMICUNIT
%token TRIGGER
%token TRIGPORT
%token TYPE
%token USEDISPLAYTEXTASCLICKCALLBACK
%token VALUE
%token VERTICALALIGNMENT
%token WSDATASOURCE
%token WSMATFILENAME
%token WSSOURCEFILENAME
%token WSMATLABCODE
%token WSMCODE
%token WSMDLFILEDATA
%token ZORDER

/* Precedences and associativities. */

/* Predefined precedences to resolve conflicts. */

%nonassoc CLOSE_PAREN
%nonassoc OPEN_PAREN
%nonassoc CLOSE_BRACKET
%nonassoc OPEN_BRACKET
%nonassoc CLOSE_BRACE
%nonassoc OPEN_BRACE

%start mdl_file
%type <Mdl_ast.mdl_file> mdl_file
%%

mdl_file:
  | mdli_file_interface { $1 }
  | mdl_file_implementation { $1 }
;

/** Section model interface **/

mdli_file_interface:
  interface_section EOF { Interface $1}
;

interface_section:
  | INTERFACENAME IDENT
    BLOCKINTERFACES OPEN_BRACE block_interfaces CLOSE_BRACE
    { make_interface $2 $5 }
;

block_interfaces:
  | { [] }
  | block_interface block_interfaces { $1 :: $2 }
;

/** Section model **/

mdl_file_implementation:
  mdl_sections EOF { Implementation $1}
;

mdl_sections:
  | { [] }
  | mdl_section mdl_sections { $1 :: $2 }
;

mdl_section:
  | model_section { $1 }
  | library_section { $1 }
  | matdata_section { $1 }
  | stateflow_section { $1 }
;

/** Section matdata **/
matdata_section:
  | MATDATA OPEN_BRACE matdata_section_item CLOSE_BRACE
    { Implementation_matdata $3 }
;

matdata_section_item:
  NUMRECORDS INT data_records
  { let loc = Location.symbol_rloc () in
    make_matdata_section_item loc $2 $3 }
;

data_records:
  | { [] }
  | data_record data_records { $1 :: $2 }
;

data_record:
  DATARECORD OPEN_BRACE TAG IDENT UDATA STRING CLOSE_BRACE
  { { matdata_record_tag = $4; matdata_record_data = $6; } }
;

/** Section stateflow **/
stateflow_section:
  | STATEFLOW OPEN_BRACE stateflow_section_items CLOSE_BRACE
    { Implementation_stateflow $3 }
;

stateflow_section_items:
  | { [] }
  | stateflow_section_item stateflow_section_items { $1 :: $2 }
;

stateflow_section_item:
  | MACHINE OPEN_BRACE stateflow_items CLOSE_BRACE { Stateflow_machine $3 }
  | TARGET OPEN_BRACE stateflow_items CLOSE_BRACE { Stateflow_target $3 }
  | CHART OPEN_BRACE stateflow_items CLOSE_BRACE { Stateflow_chart $3 }
  | STATE OPEN_BRACE stateflow_items CLOSE_BRACE { Stateflow_state $3 }
  | JUNCTION OPEN_BRACE stateflow_items CLOSE_BRACE { Stateflow_junction $3 }
  | EVENT OPEN_BRACE stateflow_items CLOSE_BRACE { Stateflow_event $3 }
  | TRANSITION OPEN_BRACE stateflow_items CLOSE_BRACE
    { Stateflow_transition $3 }
  | LDATA OPEN_BRACE stateflow_items CLOSE_BRACE { Stateflow_data $3 }
  | INSTANCE OPEN_BRACE stateflow_items CLOSE_BRACE { Stateflow_instance $3 }
;

stateflow_items:
  | { [] }
  | stateflow_item stateflow_items { $1 :: $2 }
;

stateflow_item:
  | binding { Stateflow_binding $1 }
  | TRIGGER IDENT { Stateflow_trigger $2 }
  | CHART natural { Stateflow_chart_ref $2 }
  | MACHINE natural_or_string { Stateflow_machine_ref $2 }
;

/** Section workspace **/
wsdata_section:
  | { None }
  | wsdata_section_item wsdata_section_items
    { Some ($1 :: $2) }
;

wsdata_section_items:
  | { [ ] }
  | wsdata_section_item wsdata_section_items
    { $1 :: $2 }
;

wsdata_section_item:
  | WSDATASOURCE STRING
    { Wsdatasource_item $2 }
  | WSMCODE simple_binding_value
    { Wsmcode_item $2 }
  | WSMATLABCODE simple_binding_value
    { Wsmcode_item $2 }
  | WSMDLFILEDATA STRING
    { Wsmdlfiledata_item $2 }
  | WSMATFILENAME STRING
    { Wsmatfilename_item $2 }
  | WSSOURCEFILENAME STRING
    { Wssourcefilename_item $2 }
;

/** Section library **/

library_section:
  | LIBRARY OPEN_BRACE library_sections CLOSE_BRACE
    { Implementation_library $3 }
;

library_sections:
  name_section
  configuration_set_parameters
  model_configurations
  model_configuration_set_section
  code_generation_bindings
  wsdata_section
  defaults_sections
  system_section
  { let loc = Location.symbol_rloc () in
    make_library loc $1 $2 $3 $4 $5 $6 $7 $8 }
;

/** Section model **/

model_section:
  | MODEL OPEN_BRACE model_sections CLOSE_BRACE
    { Implementation_model $3 }
;

model_sections:
  name_section
  configuration_set_parameters
  model_configurations
  model_configuration_set_section
  code_generation_bindings
  wsdata_section
  defaults_sections
  system_section
  { let loc = Location.symbol_rloc () in
    make_model loc $1 $2 $3 $4 $5 $6 $7 $8}
;

name_section:
  | NAME STRING { $2 }
  | NAME IDENT  { $2 }
;

/** Sub-section configuration set parameters **/

configuration_set_parameters:
  | { [] }
  | configuration_set_parameter_item configuration_set_parameters
    { $1 :: $2 }
;

configuration_set_parameter_item:
  | GRAPHICALINTERFACE OPEN_BRACE graphical_interface_items CLOSE_BRACE
    { Configuration_graphical_interface $3 }
  | IDENT DOT IDENT OPEN_BRACE vendor_items CLOSE_BRACE
    { Configuration_vendor_binding {
        vendor_name = make_vendor $1;
        config_name = $3;
        vendor_items = $5;
      }
    }
  | configuration_binding { $1 }
;

graphical_interface_items:
  | { [] }
  | graphical_interface_item graphical_interface_items
    { $1 :: $2 }
;

graphical_interface_item:
  | NUMROOTINPORTS natural { Graphical_inport_number $2 }
  | NUMROOTOUTPORTS natural { Graphical_outport_number $2 }
  | NUMROOTTRIGPORTS natural { Graphical_trigport_number $2 }
  | INPORT OPEN_BRACE io_port_bindings CLOSE_BRACE { Graphical_inport $3 }
  | OUTPORT OPEN_BRACE io_port_bindings CLOSE_BRACE { Graphical_outport $3 }
  | TRIGPORT OPEN_BRACE io_port_bindings CLOSE_BRACE { Graphical_trigport $3 }
  | ENABLEPORT OPEN_BRACE io_port_bindings CLOSE_BRACE
    { Graphical_enableport $3 }
  | binding { Graphical_binding $1 }
;

io_port_bindings:
  | { [] }
  | io_port_binding_item io_port_bindings
    { $1 :: $2 }
;

io_port_binding_item:
  | NAME STRING { Io_port_name $2 }
  | binding { Io_port_binding $1 }
;

configuration_binding:
  | configuration_binding_name simple_binding_value
    { Configuration_binding (mk_binding $1 $2) }
  | object_description
    { Configuration_object $1 }
;

configuration_binding_name:
  | TAG { "Tag" }
  | IDENT { $1 }
;

object_description:
  | OBJECT OPEN_BRACE object_items CLOSE_BRACE
    { make_object_description $3 }
;

object_items:
  | { [] }
  | object_item object_items
    { $1 :: $2 }
;

object_item:
  | vendor_dollar_binding { Object_vendor_binding $1 }
  | binding { Object_binding $1 }
  | array_description { Object_array $1 }
  | object_description { Object_item $1 }
  | NAME STRING { Object_name $2 }
  | TYPE STRING { Object_type $2 }
;

vendor_items:
  | { [] }
  | vendor_item vendor_items { $1 :: $2 }
;

vendor_item:
  | vendor_dollar_binding { $1 }
  | array_item { Vendor_binding $1 }
;

vendor_dollar_binding:
  | dollar_object_id { Vendor_object_id $1 }
  | dollar_classname { Vendor_classname $1 }
  | dollar_backupclass { Vendor_backupclass $1 }
  | dollar_propname { Vendor_propname $1 }
;

dollar_propname:
  | DOLLAR_PROPNAME STRING { $2 }
;

dollar_classname:
  | DOLLAR_CLASSNAME STRING { $2 }
;

dollar_backupclass:
  DOLLAR_BACKUPCLASS STRING { $2 }
;

/** Sub-section code_generation_bindings **/

code_generation_bindings:
  | { [] }
  | configuration_binding code_generation_bindings { $1 :: $2 }
 ;

/** Sub-section default_sections **/

defaults_sections:
  | { [] }
  | defaults_section defaults_sections { $1 :: $2 }
;

defaults_section:
  | block_graphical_defaults_section { Block_graphical_defaults_section $1 }
  | block_parameter_defaults_section { Block_parameter_defaults_section $1 }
  | annotation_graphical_defaults_section { Annotation_graphical_defaults_section $1 }
  | line_graphical_defaults_section { Line_graphical_defaults_section $1 }
  | mask_graphical_defaults_section { Mask_graphical_defaults_section $1 }
  | mask_parameter_defaults_section { Mask_parameter_defaults_section $1 }
;

bindings:
  | { [] }
  | binding bindings
    { $1 :: $2 }
;

binding:
  | binding_name binding_value
    { mk_binding $1 $2 }
  | LIST OPEN_BRACE
      LISTTYPE binding_name
      bindings
    CLOSE_BRACE
    { mk_binding $4 (Value_bindings $5) }
;

binding_name:
  | IDENT { $1 }
  | BLOCKTYPENAME { Mdl_block_types_print.string_of_block_type $1 }
  | LOCATION { "Location" }
  | VALUE { "Value" }
  | DATATYPE { "DataType" }
  | STR { "String" }
;

binding_value:
  | simple_binding_value
    { Value_simple $1 }
  | IDENT
    { Value_ident $1 }
  | OPEN_BRACKET simple_binding_value_array CLOSE_BRACKET
    { $2 }
  | OPEN_BRACE bindings CLOSE_BRACE
    { Value_bindings $2 }
;

simple_binding_value:
  | BOOL
    { Bool $1 }
  | FLOAT
    { Float $1 }
  | INT
    { Int $1 }
  | STRING
    { String $1 }
  | MSTRING
    { Mdl_string $1 }
;

simple_binding_value_array:
  | simple_binding_value_vector
    { $1 }
  | simple_binding_value_vector
    SEMICOLON
    simple_binding_value_vector_semicolons
    { Value_matrix ($1 :: $3) }
;

simple_binding_value_vector:
  | simple_binding_value_commas
    { Value_vector $1 }
;

simple_binding_value_commas:
  | { [] }
  | simple_binding_value
    COMMA simple_binding_value_commas
    { $1 :: $3 }
  | simple_binding_value
    simple_binding_value_commas
    { $1 :: $2 }
;

simple_binding_value_vector_semicolons:
  | simple_binding_value_vector
    { [ $1 ] }
  | simple_binding_value_vector
    SEMICOLON simple_binding_value_vector_semicolons
    { $1 :: $3 }
;

natural_commas:
  | { [ ] }
  | natural natural_commas
    { $1 :: $2 }
  | natural COMMA natural_commas
    { $1 :: $3 }
;

natural_vector:
  | OPEN_BRACKET natural_commas CLOSE_BRACKET
    { $2 }
;

int_commas:
  | { [ ] }
  | INT int_commas
    { $1 :: $2 }
  | INT COMMA int_commas
    { $1 :: $3 }
;

int_vector:
  | OPEN_BRACKET int_commas CLOSE_BRACKET
    { $2 }
;

/** Section configuration set **/

model_configuration_set_section:
  | VENDOR DOT CONFIGSET
    OPEN_BRACE dollar_propname dollar_object_id CLOSE_BRACE
    { Some
      {
        configuration_vendor = make_vendor $1;
        configuration_name = "ConfigSet";
        configuration_propname = $5;
        configuration_object_id = $6;
      }
    }
  | { None }
;

dollar_object_id:
  DOLLAR_OBJECTID INT
  { let loc = Location.symbol_rloc () in
    make_object_id loc $2 }
;

/** Section block defaults section **/
block_graphical_defaults_section:
  BLOCKDEFAULTS OPEN_BRACE block_graphical_defaults CLOSE_BRACE { $3 }
;

block_graphical_defaults:
  | { [] }
  | block_graphical_default block_graphical_defaults { $1 :: $2 }
;

font_and_color:
  | background { Background $1 }
  | drop_shadow { Drop_shadow $1 }
  | font_item { Font_item $1 }
  | foreground { Foreground $1 }
;

block_graphical_default:
  | mirror { Block_mirror $1 }
  | name_placement { Block_name_placement $1 }
  | orientation { Block_orientation $1 }
  | rotation { Block_rotation $1 }
  | show_name { Block_show_name $1 }
  | font_and_color { Block_font_and_color $1 }
  | zorder { Block_zorder $1 }
;

/** Section block parameter defaults section **/

block_parameter_defaults_section:
  | BLOCKPARAMETERDEFAULTS OPEN_BRACE
      block_parameter_defaults_list
    CLOSE_BRACE
    { $3 }
;

block_parameter_defaults_list:
  | { [] }
  | block_parameter_defaults block_parameter_defaults_list { $1 :: $2 }
;

block_parameter_defaults:
  BLOCK OPEN_BRACE block_type parameter_defaults CLOSE_BRACE
  { { block_type = $3; parameter_defaults = $4; } }
;

parameter_defaults:
  | { [] }
  | parameter_default parameter_defaults { $1 :: $2 }
;

parameter_default:
  | PORT simple_binding_value
    { mk_port_binding (Value_simple $2) }
  | block_treat_as_atomic_unit
    { $1 }
  | binding
    { $1 }
;

block_treat_as_atomic_unit:
  | TREATASATOMICUNIT bool_or_string
    { mk_treat_as_atomic_unit_binding (Value_simple $2) }
;

/** Section annotation defaults section **/
annotation_tag:
  | TAG STRING
    { $2 }
;

annotation_graphical_defaults_section:
  ANNOTATIONDEFAULTS OPEN_BRACE annotation_graphical_defaults CLOSE_BRACE { $3 }
;

annotation_graphical_defaults:
  | { [] }
  | annotation_graphical_default annotation_graphical_defaults { $1 :: $2 }
;

annotation_graphical_default:
  | font_and_color { Font_and_color $1 }
  | horizontal_alignment { Horizontal_alignment $1 }
  | vertical_alignment { Vertical_alignment $1 }
  | text_as_click_cb { Text_as_click_cb $1 }
  | text_click_fcn { Click_fcn $1 }
  | tex_mode_option { Tex_mode $1 }
  | interpreter { Interpreter $1 }
;

/** Section line defaults section **/

line_graphical_defaults_section:
  LINEDEFAULTS OPEN_BRACE line_graphical_defaults CLOSE_BRACE { $3 }
;

line_graphical_defaults:
  | { [] }
  | line_graphical_default line_graphical_defaults { $1 :: $2 }
;

line_graphical_default:
  | font_item { Line_font_item $1 }
;

/** Section mask defaults section **/

mask_graphical_defaults_section:
  | MASKDEFAULTS OPEN_BRACE mask_graphical_defaults CLOSE_BRACE { $3 }
;

mask_graphical_defaults:
  | { [] }
  | mask_graphical_default mask_graphical_defaults { $1 :: $2 }
;

mask_graphical_default:
  | binding { $1 }
;

mask_parameter_defaults_section:
  | MASKPARAMETERDEFAULTS OPEN_BRACE mask_parameter_defaults CLOSE_BRACE
    { $3 }
;

mask_parameter_defaults:
  | { [] }
  | binding mask_parameter_defaults { $1 :: $2 }
;

location:
/* A vector of 2 points */
  | LOCATION int_vector {
    let loc = Location.symbol_rloc () in
    make_mdl_location loc $2 }
;

/** Section system section **/

system_section:
  | SYSTEM OPEN_BRACE
      name_section location bindings blocks lines annotations
    CLOSE_BRACE
    {
      {
        system_name = $3;
        system_location = $4;
        system_bindings = $5;
        system_blocks = $6;
        system_lines = $7;
        system_annotations = $8;
      }
    }
;

block_interface:
  BLOCK OPEN_BRACE block_interface_body CLOSE_BRACE
  { $3 }
;

block_interface_body:
  | block_type
    block_source_type_opt
    block_source_block_opt
    block_ports_description
    block_interface_parameters
    { make_block_interface $1 $2 $3 $4 $5 }
;

block_source_type_opt:
  | { None }
  | block_source_type { Some $1 }
;
block_source_block_opt:
  | { None }
  | block_source_block { Some $1 }
;

block_interface_parameters:
  | BLOCKINTERFACEPARAMETERS OPEN_BRACE block_interface_params CLOSE_BRACE
    { $3 }
;

block_interface_params:
  | { [] }
  | block_interface_param block_interface_params { $1 :: $2 }
;

block_interface_param:
  | interface_binding_name COLON STRING
    { make_block_interface_parameter $1 $3 }
  | interface_binding_name COLON IDENT
    { make_block_interface_parameter $1 $3 }
;

interface_binding_name:
  | binding_name { $1 }
  | PORT { "Port" }
;

blocks:
  | { [] }
  | block blocks { $1 :: $2 }
;

block:
  BLOCK OPEN_BRACE block_items CLOSE_BRACE
  { Block $3 }
;

block_items:
  | { [] }
  | block_item block_items { $1 :: $2 }
;

block_item:
  | block_type { Block_type $1 }
  | block_name { Block_name $1 }
  | block_source_block { Block_source_block $1 }
  | block_source_type { Block_source_type $1 }
  | block_port { $1 }
  | block_ports_description { Block_ports_description $1 }
  | block_position { Block_position $1 }
  | block_tag { Block_tag $1 }
  | block_sid { Block_sid $1 }
  | block_state { Block_state $1 }
  /* FIXME: Is this one a bug?
     Found in only one example as an array of size 0! */
  | array_description { Block_array $1 }
  | object_description { Block_object $1 }
  | system_section { Block_system $1 }
  | dimension
    { Block_binding (mk_dimension_binding (Value_simple $1)) }
  | port_number
    { Block_binding (mk_port_number_binding (Value_simple $1)) }
  | parameter_default { Block_binding $1 }
  | block_graphical_default { Block_graphical_default $1 }
;

block_type:
  | BLOCKTYPE OUTPORT { Mdl_block_types.Outport }
  | BLOCKTYPE INPORT { Mdl_block_types.Inport }
  | BLOCKTYPE BLOCKTYPENAME { $2 }
  | BLOCKTYPE STRING
    { let loc = Location.symbol_rloc () in
      mk_block_type_from_string_spec loc $2 }
;

block_source_block:
  | SOURCEBLOCK STRING { $2 }
;

block_source_type:
   | SOURCETYPE STRING { $2 }
   | SOURCETYPE VENDOR { $2 }
;

block_name:
  | name_section { $1 }
;

block_port:
  | PORT OPEN_BRACE port_body CLOSE_BRACE
    { Block_port $3 }
/*  | PORT simple_binding_value
     { Block_binding (mk_port_binding (Value_simple $2)) } */
;

block_ports_description:
  | PORTS natural_vector
    { $2 }
;

block_position:
  | POSITION natural_vector
    { $2 }
;

block_tag:
  | TAG simple_binding_value
    { $2 }
;

block_sid:
  | SID natural
    { Sid_natural $2 }
  | SID STRING
    { Sid_string $2 }
;

block_state:
  | STATE simple_binding_value
    { $2 }
;

/*block_binding:
  | binding { $1 }
;*/

background:
  | BACKGROUNDCOLOR STRING
    { $2 }
;

drop_shadow:
  | DROPSHADOW BOOL
    { $2 }
;

foreground:
  | FOREGROUNDCOLOR STRING
    { $2 }
;

mirror:
  | BLOCKMIRROR BOOL
    { $2 }
;

rotation:
  | BLOCKROTATION natural
    { $2 }
;

orientation:
  | ORIENTATION STRING
    { $2 }
;

name_placement:
  | NAMEPLACEMENT STRING
    { $2 }
;

show_name:
  | SHOWNAME BOOL
    { $2 }
;

horizontal_alignment:
  | HORIZONTALALIGNMENT STRING
    { let loc = Location.symbol_rloc () in
      mk_horizontal_alignment loc $2 }
;

vertical_alignment:
  | VERTICALALIGNMENT STRING
    { let loc = Location.symbol_rloc () in
      mk_vertical_alignment loc $2 }
;

text_as_click_cb:
  | USEDISPLAYTEXTASCLICKCALLBACK BOOL { $2 }
;

text_click_fcn:
  | CLICKFCN STRING { $2 }
;

tex_mode_option:
  | TEXMODE BOOL { $2 }
  | TEXMODE STRING {
    let loc = Location.symbol_rloc () in
    bool_of_mdl_string loc $2 }
;

interpreter:
  | INTERPRETER STRING { $2 }
;

zorder:
  | ZORDER INT { $2 }
;

port_number:
  | PORTNUMBER simple_binding_value { $2 }
;

port_name:
  | { None }
  | name_section { Some $1 }
;

port_body:
  | PORTNUMBER natural port_name port_bindings
    { { port_number = $2; port_name = $3; port_bindings = $4; } }
;

port_bindings:
  | { [] }
  | port_binding port_bindings
    { $1 :: $2 }
;

port_binding:
  | binding_name simple_binding_value
    { Port_binding (mk_binding $1 (Value_simple $2)) }
  | VENDOR DOT IDENT OPEN_BRACE vendor_items CLOSE_BRACE
    { Port_vendor_binding (make_vendor_binding $1 $3 $5) }
  | IDENT DOT IDENT OPEN_BRACE vendor_items CLOSE_BRACE
    { Port_vendor_binding (make_vendor_binding $1 $3 $5) }
  | array_description { Port_array $1 }
;

natural:
  | INT
    { let loc = Location.symbol_rloc () in
      make_natural loc $1 }
;

natural_or_string:
  | INT
    { let loc = Location.symbol_rloc () in
      ignore (make_natural loc $1);
      Int $1 }
  | STRING
    { let loc = Location.symbol_rloc () in
      ignore (natural_of_mdl_string loc $1);
      String $1 }
;

bool_or_string:
  | BOOL
    { Bool $1 }
  | STRING
    { let loc = Location.symbol_rloc () in
      ignore (bool_of_mdl_string loc $1);
      String $1 }
;

lines:
  | { [] }
  | line lines { $1 :: $2 }
;

line:
  | LINE OPEN_BRACE line_items CLOSE_BRACE { Line $3 }
;

line_items:
  | line_item { [ $1 ] }
  | line_item line_items { $1 :: $2 }
;

line_item:
  | name_section { Line_name $1 }
  | line_type { Line_type $1 }
  | labels { Line_labels $1 }
  | source { Line_source $1 }
  | target { Line_target $1 }
  | points { Line_points $1 }
  | line_graphical_default { Line_graphical_default $1 }
;

line_type:
  | LINETYPE STRING
    { let loc = Location.symbol_rloc () in
      mk_line_type loc $2 }
;

font_item:
  | FONTANGLE STRING { Font_angle $2 } /* Default is "normal" */
  | FONTNAME STRING { Font_name $2 }  /* Default is "Helvetica" */
  | FONTSIZE natural { Font_size $2 } /* Default could be 10 */
  | FONTWEIGHT STRING { Font_weight $2 } /* Default is "normal" */
;

labels:
  | LABELS integer_matrix { $2 }
;

integer_matrix:
  | OPEN_BRACKET simple_binding_value_array CLOSE_BRACKET
    { let loc = Location.symbol_rloc () in
      make_integer_matrix loc $2 }
  | STRING
    { let loc = Location.symbol_rloc () in
      make_integer_matrix_from_string loc $1 }
;

source:
  | SRCBLOCK STRING SRCPORT port_value
    { Source { connector_block = $2; connector_port = $4; } }
;

port_value:
  | natural { Port_number $1 }
  | TRIGGER { Port_trigger }
  | ENABLE { Port_enable }
  | STATE { Port_state }
  | IDENT { Port_ident $1 }
;

destination:
  | DSTBLOCK STRING DSTPORT port_value
    { Destination { connector_block = $2; connector_port = $4; } }
;

target:
  | destination { Target_destination $1; }
  | branch { Target_branch $1; }
;

points:
  | POINTS integer_matrix
    { $2 }
;

branch:
  | BRANCH OPEN_BRACE branch_items CLOSE_BRACE { Branch $3 }
;

branch_items:
  | { [] }
  | branch_item branch_items { $1 :: $2 }
;

branch_item:
  | labels { Branch_labels $1 }
  | connect_type { Branch_type $1 }
  | source { Branch_source $1 }
  | target { Branch_target $1 }
  | points { Branch_points $1 }
;

connect_type:
  | CONNECTTYPE STRING
    { let loc = Location.symbol_rloc () in
      mk_connect_type loc $2 }
;

annotations:
  | { [] }
  | annotation annotations { $1 :: $2 }
;

annotation:
  | ANNOTATION OPEN_BRACE annotation_items CLOSE_BRACE
    { Annotation $3 }
;

annotation_items:
  | { [] }
  | annotation_item annotation_items { $1 :: $2 }
;

annotation_name:
  | name_section { $1 }
  | TEXT STRING { $2 }
;

annotation_item:
  | annotation_name { Annotation_name $1 }
  | block_position { Annotation_position $1 }
  | block_sid { Annotation_sid $1 }
  | annotation_tag { Annotation_tag $1 }
  | zorder { Annotation_zorder $1 }
  | annotation_graphical_default { Annotation_graphical_default $1 }

/** Section model description list **/

model_configurations:
  | { [] }
  | array_description model_configurations { $1 :: $2}
;

array_description:
  | ARRAY OPEN_BRACE array_contents CLOSE_BRACE { $3 }
;

array_contents:
  TYPE STRING
  dimension
  array_items
  PROPNAME STRING
  {
    {
      array_type =
        begin
          let loc = Location.symbol_rloc () in
          mk_array_type loc $2
        end;
      array_dimension = $3;
      array_bindings = $4;
      array_propname = $6;
    }
  }
;

dimension:
  | DIMENSION natural_or_string { $2 }
;

array_items:
  | { [] }
  | array_item array_items { $1 :: $2 }
;

array_item:
  | binding
    { Array_binding $1 }
  | name_section
    { Array_name $1 }
  | VENDOR DOT IDENT OPEN_BRACE vendor_items CLOSE_BRACE
    { Array_vendor_binding (make_vendor_binding $1 $3 $5) }
  | VENDOR DOT CONFIGSET OPEN_BRACE vendor_items CLOSE_BRACE
    { Array_vendor_configset (make_vendor $1, $5) }
  | IDENT DOT IDENT OPEN_BRACE vendor_items CLOSE_BRACE
    { Array_vendor_binding (make_vendor_binding $1 $3 $5) }
  | CUSTOMPROPERTY OPEN_BRACE custom_property_bindings CLOSE_BRACE
    { Array_custom_property $3 }
  | array_description
    { Array_sub_array $1 }
  | matstruct_description
    { Array_matstruct $1 }
  | object_description
    { Array_object $1 }
;

matstruct_description:
  | MATSTRUCT OPEN_BRACE matstruct_items CLOSE_BRACE
    { $3 }
;

matstruct_items:
  | { [] }
  | matstruct_item matstruct_items { $1 :: $2 }
;

matstruct_item:
  | TYPE STRING { Matstruct_type $2 }
  | NAME STRING { Matstruct_name $2 }
  | binding { Matstruct_binding $1 }
;

custom_property_bindings:
  DATATYPE STRING
  enumstrpairs
  name_value_pair
  {
    let name, v = $4 in
    {
      custom_property_type = $2;
      custom_property_enum_str_pairs = $3;
      custom_property_name = name;
      custom_property_value = v;
    }
  }
;

name_value_pair:
  NAME STRING
  VALUE simple_binding_value
  { $2, $4 }
;

value_string_pair:
  VALUE simple_binding_value
  STR STRING
  { $2, $4 }
;

value_string_pair_list:
  | { [] }
  | value_string_pair value_string_pair_list { $1 :: $2 }
;

enumstrpairs:
  | { [] }
  | ENUMSTRPAIRS OPEN_BRACE value_string_pair_list CLOSE_BRACE
    { $3 }
;

/*

 Local Variables:
  compile-command: "cd ..; make"
  End:

*/
