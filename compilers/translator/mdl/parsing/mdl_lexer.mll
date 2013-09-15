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

{

(* Prelude part: this is pure Caml. *)

open Lexing;;
open Mdl_block_types;;
open Mdl_parser;;

(** {6 Lexing errors} *)

type error =
   | Illegal_character of char
   | Illegal_escape of string
   | Unterminated_string
(** The various errors when lexing. *)
;;

exception Error of error * Lexing.position * Lexing.position;;

(** {6 Explaining lexing errors} *)

let report_error ppf = function
  | Illegal_character c ->
      Format.fprintf ppf "Illegal character (%C)" c
  | Illegal_escape s ->
      Format.fprintf ppf "Illegal escape (%S)" s
  | Unterminated_string ->
      Format.fprintf ppf "Unterminated string"
;;

(** {6 The block type table} *)

let block_type_table = Hashtbl.create 251;;

List.iter
  (fun (bt, tok) -> Hashtbl.add block_type_table bt tok) [
    "Abs", Abs;
    "ActionPort", ActionPort;
    "Actuator", Actuator;
    "ArithShift", ArithShift;
    "Assertion", Assertion;
    "Assignment", Assignment;
    "AsynchronousTaskSpecification", AsynchronousTaskSpecification;
    "Backlash", Backlash;
    "Bias", Bias;
    "BusAssignment", BusAssignment;
    "BusCreator", BusCreator;
    "BusSelector", BusSelector;
    "BusToVector", BusToVector;
    "Clock", Clock;
    "CombinatorialLogic", CombinatorialLogic;
    "ComplexToMagnitudeAngle", ComplexToMagnitudeAngle;
    "ComplexToRealImag", ComplexToRealImag;
    "Concatenate", Concatenate;
    "Constant", Constant;
    "DataStoreMemory", DataStoreMemory;
    "DataStoreRead", DataStoreRead;
    "DataStoreWrite", DataStoreWrite;
    "DataTypeConversion", DataTypeConversion;
    "DataTypeDuplicate", DataTypeDuplicate;
    "DeadZone", DeadZone;
    "Delay", Delay;
    "Demux", Demux;
    "Derivative", Derivative;
    "DigitalClock", DigitalClock;
    "DiscreteFilter", DiscreteFilter;
    "DiscreteFir", DiscreteFir;
    "DiscreteIntegrator", DiscreteIntegrator;
    "DiscretePulseGenerator", DiscretePulseGenerator;
    "DiscreteStateSpace", DiscreteStateSpace;
    "DiscreteTransferFcn", DiscreteTransferFcn;
    "DiscreteZeroPole", DiscreteZeroPole;
    "Display", Display;
    "DotProduct", DotProduct;
    "DSPFlip", DSPFlip;
    "ElementaryMath", ElementaryMath;
    "EnablePort", EnablePort;
    "Fcn", Fcn;
    "Find", Find;
    "ForEach", ForEach;
    "ForIterator", ForIterator;
    "FrameConversion", FrameConversion;
    "From", From;
    "FromFile", FromFile;
    "FromWorkspace", FromWorkspace;
    "FunctionCallSplit", FunctionCallSplit;
    "FunctionCallFeedbackLatch", FunctionCallFeedbackLatch;
    "Gain", Gain;
    "Goto", Goto;
    "GotoTagVisibility", GotoTagVisibility;
    "Ground", Ground;
    "HitCross", HitCross;
    "If", If;
    "InitialCondition", InitialCondition;
    (* Rem: also a keyword *)
    "Inport", Inport;
    "InportShadow", InportShadow;
    "Integrator", Integrator;
    "Interpolation_n-D", Interpolation_n_D;
    "Logic", Logic;
    "Lookup", Lookup;
    "Lookup2D", Lookup2D;
    "Lookup_n-D", Lookup_n_D;
    "LookupNDDirect", LookupNDDirect;
    "M-S-Function", M_S_Function;
    "MATLABFcn", MATLABFcn;
    "MagnitudeAngleToComplex", MagnitudeAngleToComplex;
    "ManualSwitch", ManualSwitch;
    "Math", Math;
    "Memory", Memory;
    "Merge", Merge;
    "MinMax", MinMax;
    "ModelReference", ModelReference;
    "MultiPortSwitch", MultiPortSwitch;
    "Mux", Mux;
    (* Rem: also a keyword *)
    "Outport", Outport;
    "PMComponent", PMComponent;
    "PMIOPort", PMIOPort;
    "PermuteDimensions", PermuteDimensions;
    "Polyval", Polyval;
    "PreLookup", PreLookup;
    "Probe", Probe;
    "Product", Product;
    "Quantizer", Quantizer;
    "RandomNumber", RandomNumber;
    "RateLimiter", RateLimiter;
    "RateTransition", RateTransition;
    "RealImagToComplex", RealImagToComplex;
    "Reference", Reference;
    "RelationalOperator", RelationalOperator;
    "Relay", Relay;
    "Reshape", Reshape;
    "Rounding", Rounding;
    "S-Function", S_Function;
    "SampleTimeMath", SampleTimeMath;
    "Saturate", Saturate;
    "Scope", Scope;
    "SecondOrderIntegrator", SecondOrderIntegrator;
    "Selector", Selector;
    "Sensor", Sensor;
    "SignalConversion", SignalConversion;
    "SignalFromWorkspace", SignalFromWorkspace;
    "SignalGenerator", SignalGenerator;
    "SignalToWorkspace", SignalToWorkspace;
    "SignalSpecification", SignalSpecification;
    "SignalViewerScope", SignalViewerScope;
    "Signum", Signum;
    "Simport_Unknown", Simport_Unknown;
    "Sin", Sin;
    "Sqrt", Sqrt;
    "Squeeze", Squeeze;
    "StateSpace", StateSpace;
    "Step", Step;
    "Stop", Stop;
    "SubSystem", SubSystem;
    "Sum", Sum;
    "Switch", Switch;
    "SwitchCase", SwitchCase;
    "Terminator", Terminator;
    "ToFile", ToFile;
    "ToWorkspace", ToWorkspace;
    "TransferFcn", TransferFcn;
    "TransportDelay", TransportDelay;
    "TriggerPort", TriggerPort;
    "Trigonometry", Trigonometry;
    "UnaryMinus", UnaryMinus;
    "UniformRandomNumber", UniformRandomNumber;
    "UnitDelay", UnitDelay;
    "Unbuffer", Unbuffer;
    "VariableTransportDelay", VariableTransportDelay;
    "Width", Width;
    "WhileIterator", WhileIterator;
    "ZeroOrderHold", ZeroOrderHold;
    "ZeroPole", ZeroPole;
]
;;

(** {6 The keyword table} *)

let keyword_table = Hashtbl.create 111;;

List.iter
 (fun (kwd, tok) -> Hashtbl.add keyword_table kwd tok) [
  "$BackupClass", DOLLAR_BACKUPCLASS;
  "$ClassName", DOLLAR_CLASSNAME;
  "$ObjectID", DOLLAR_OBJECTID;
  "$PropName", DOLLAR_PROPNAME;
  "Annotation", ANNOTATION;
  "AnnotationDefaults", ANNOTATIONDEFAULTS;
  "Array", ARRAY;
  "BackgroundColor", BACKGROUNDCOLOR;
  "Block", BLOCK;
  "BlockDefaults", BLOCKDEFAULTS;
  "BlockInterfaces", BLOCKINTERFACES;
  "BlockInterfaceParameters", BLOCKINTERFACEPARAMETERS;
  "BlockMirror", BLOCKMIRROR;
  "BlockParameterDefaults", BLOCKPARAMETERDEFAULTS;
  "BlockRotation", BLOCKROTATION;
  "BlockType", BLOCKTYPE;
  "Branch", BRANCH;
  "chart", CHART;
  "ClickFcn", CLICKFCN;
  "ConfigSet", CONFIGSET;
  "ConnectType", CONNECTTYPE;
  "CustomProperty", CUSTOMPROPERTY;
  "data", LDATA;
  "Data", UDATA;
  "DataRecord", DATARECORD;
  "DataType", DATATYPE;
  "Dimension", DIMENSION;
  "DropShadow", DROPSHADOW;
  "DstBlock", DSTBLOCK;
  "DstPort", DSTPORT;
  "enable", ENABLE;
  "Enableport", ENABLEPORT;
  "EnumStrPairs", ENUMSTRPAIRS;
  "event", EVENT;
  "FontAngle", FONTANGLE;
  "FontName", FONTNAME;
  "FontSize", FONTSIZE;
  "FontWeight", FONTWEIGHT;
  "ForegroundColor", FOREGROUNDCOLOR;
  "GraphicalInterface", GRAPHICALINTERFACE;
  "HorizontalAlignment", HORIZONTALALIGNMENT;
  "Inport", INPORT;
  "Interpreter", INTERPRETER;
  "instance", INSTANCE;
  "junction", JUNCTION;
  "Labels", LABELS;
  "Library", LIBRARY;
  "Line", LINE;
  "LineType", LINETYPE;
  "LineDefaults", LINEDEFAULTS;
  "List", LIST;
  "ListType", LISTTYPE;
  "Location", LOCATION;
  "machine", MACHINE;
  "MaskDefaults", MASKDEFAULTS;
  "MaskParameterDefaults", MASKPARAMETERDEFAULTS;
  "MatData", MATDATA;
  "MATStruct", MATSTRUCT;
  "Model", MODEL;
  "Name", NAME;
  "NamePlacement", NAMEPLACEMENT;
  "NumRecords", NUMRECORDS;
  "NumRootInports", NUMROOTINPORTS;
  "NumRootOutports", NUMROOTOUTPORTS;
  "NumRootTrigports", NUMROOTTRIGPORTS;
  "Object", OBJECT;
  "Orientation", ORIENTATION;
  "Outport", OUTPORT;
  "on", BOOL true;
  "off", BOOL false;
  "Points", POINTS;
  "Port", PORT;
  "PortNumber", PORTNUMBER;
  "Ports", PORTS;
  "Position", POSITION;
  "PropName", PROPNAME;
  "Scicos", VENDOR "Scicos";
  "SID", SID;
  "ShowName", SHOWNAME;
  "Simulink", VENDOR "Simulink";
  "SourceBlock", SOURCEBLOCK;
  "SourceType", SOURCETYPE;
  "SrcBlock", SRCBLOCK;
  "SrcPort", SRCPORT;
  "Stateflow", STATEFLOW;
  "String", STR;
  "System", SYSTEM;
  "state", STATE;
  "Tag", TAG;
  "target", TARGET;
  "Text", TEXT;
  "TeXMode", TEXMODE;
  "transition", TRANSITION;
  "TreatAsAtomicUnit", TREATASATOMICUNIT;
  "trigger", TRIGGER;
  "Trigport", TRIGPORT;
  "Type", TYPE;
  "UseDisplayTextAsClickCallback", USEDISPLAYTEXTASCLICKCALLBACK;
  "Value", VALUE;
  "VerticalAlignment", VERTICALALIGNMENT;
  "WSDataSource", WSDATASOURCE;
  "WSMATFileName", WSMATFILENAME;
  "WSSourceFileName", WSSOURCEFILENAME;
  "WSMATLABCode", WSMATLABCODE;
  "WSMCode", WSMCODE;
  "WSMdlFileData", WSMDLFILEDATA;
  "ZOrder", ZORDER;
]
;;

let token_of_ident s =
  assert (String.length s > 0);
  try Hashtbl.find keyword_table s with
  | Not_found ->
    try BLOCKTYPENAME (Hashtbl.find block_type_table s) with
    | Not_found -> IDENT s
;;

let token_of_number fractional_part exponent_part lexem =
  let lf = String.length fractional_part
  and le = String.length exponent_part in
  match lf, le with
  | 0, 0 -> INT lexem
  (* We could also admit:
     | 0, _ -> INT lexem
     meaning that we acknowledge a decimal exponent for integer numbers,
     provided we verify that the resulting number is indeed an integer!
     We must forbid for instance 20e-2 !
  *)
  | _, _ -> FLOAT lexem
;;

let token_of_strings (s, ss as mstring) =
  match ss with
  | [] -> STRING s
  | _ -> MSTRING mstring
;;

(** {6 Keeping the internal buffer locations up to date} *)

let update_loc lexbuf fname line absolute chars =
  let pos = lexbuf.lex_curr_p in
  lexbuf.lex_curr_p <- {
    pos with
    pos_fname = fname;
    pos_lnum = if absolute then line else pos.pos_lnum + line;
    pos_bol = pos.pos_cnum - chars;
  }
;;

(** Add one to the current line counter of the file being lexed. *)
let incr_line_num lexbuf =
  update_loc lexbuf (Configuration.get_source_file ()) 1 false 0
;;

(** {6 Lexing the string tokens} *)
let initial_string_buffer = String.create 256;;

let string_buff = ref initial_string_buffer
and string_index = ref 0
;;

let string_start_pos = ref None;;

let reset_string_buffer () =
  string_buff := initial_string_buffer;
  string_index := 0
;;

let store_string_char c =
  if !string_index >= String.length !string_buff then begin
    let new_buff = String.create (String.length !string_buff * 2) in
      String.blit !string_buff 0
                  new_buff 0 (String.length !string_buff);
      string_buff := new_buff
  end;
  String.unsafe_set !string_buff !string_index c;
  incr string_index
;;

let get_stored_string () =
  let s = String.sub !string_buff 0 !string_index in
  string_buff := initial_string_buffer;
  s
;;

let get_string_queue, reset_string_queue =
  let string_queue = ref [] in
  (fun () ->
   let strs = List.rev !string_queue in
   string_queue := [];
   strs),
  (fun () ->
   string_queue := [])
;;

let char_for_character = function
  | '\\' -> '\\'
  | '\"' -> '\"'
  | 'n' -> '\n'
  | 't' -> '\t'
  | 'b' -> '\b'
  | 'r' -> '\r'
  | c ->
    Say.fatal_error
      (Printf.sprintf "Unknown escaped character %C" c)
;;

}

(** The lexer: this is the pure ocamllex part. *)

let newline = ( '\n' | '\r' | "\r\n" )
let blank = [ ' ' '\t' '\012' ]
let whites = [ ' ' '\t' ]*

(** {6 Floating point numbers} *)

let decimal_digit = [ '0'-'9' ]
let unsigned_decimal_literal = decimal_digit ( decimal_digit | '_' )*

let sign = [ '+' '-' ]

let decimal_literal = sign? unsigned_decimal_literal

let scientific_notation = [ 'e' 'E' 'd' 'D' ]

let unsigned_decimal_float_literal =
  unsigned_decimal_literal
  ('.' unsigned_decimal_literal* )?
  (scientific_notation decimal_literal)?

let float_literal = (sign)? unsigned_decimal_float_literal

(** {3 Identifiers} *)
let lowercase_alphabetic = [ 'a' - 'z' ]
let uppercase_alphabetic = [ 'A' - 'Z' ]

let inside_ident =
    lowercase_alphabetic
  | uppercase_alphabetic
  | decimal_digit
  | '_' | '-'

let ident =
    lowercase_alphabetic inside_ident*
  | uppercase_alphabetic inside_ident*

let escaped_character =
    "\\" [ '\\' '\"' 'n' 't' 'b' 'r' ]
    (* ` Helping emacs }]) *)

(** {3 The main lexer. *)

rule token = parse
  | newline
    { incr_line_num lexbuf;
      token lexbuf }
  | blank +
    { token lexbuf }

  (* Numbers *)
  | unsigned_decimal_literal 'U'
    { INT (Lexing.lexeme lexbuf) }

  | "NaN"
    { FLOAT (Lexing.lexeme lexbuf) }
  | (sign ?) ("inf" | "Inf")
    { FLOAT (Lexing.lexeme lexbuf) }

  | (sign ?) (unsigned_decimal_literal)
    (('.' unsigned_decimal_literal* )? as fractional_part)
    ((scientific_notation decimal_literal)? as exponent_part)
    { token_of_number fractional_part exponent_part (Lexing.lexeme lexbuf) }

  (* Strings *)
  | '\"'
    {
      reset_string_buffer ();
      string_start_pos :=
        Some (lexbuf.lex_start_p, lexbuf.lex_curr_p);
      string lexbuf;
      begin match !string_start_pos with
      | Some (start_pos, _) -> lexbuf.lex_start_p <- start_pos
      | _ -> assert false end;
      let s = get_stored_string () in
      strings lexbuf;
      token_of_strings (s, get_string_queue ())
    }

  (* Identifiers *)
  | ident
    { token_of_ident (Lexing.lexeme lexbuf) }
  | "$" ident
    { token_of_ident (Lexing.lexeme lexbuf) }

  (* Usual simple tokens *)
  | "(" { OPEN_PAREN }
  | ")" { CLOSE_PAREN }
  | "{" { OPEN_BRACE }
  | "}" { CLOSE_BRACE }
  | "[" { OPEN_BRACKET }
  | "]" { CLOSE_BRACKET }
  | "," { COMMA }
  | ":" { COLON }
  | ";" { SEMICOLON }
  | "." { DOT }

  | '#' [^ '\n' '\r']* newline
    { incr_line_num lexbuf;
      token lexbuf }

  | eof { EOF }
  | _
    { raise
        (Error
           (Illegal_character (Lexing.lexeme_char lexbuf 0),
            lexbuf.lex_start_p,
            lexbuf.lex_curr_p)) }

and strings = parse
  | whites newline whites (*'\"'*)
    (* FIXME *)
    { reset_string_queue (); }

and string = parse
  | '\"'
    { () }
 (*  | '\\' newline (whites as spaces)
    { incr_escaped_line_num lexbuf spaces;
      string lexbuf } *)
  | escaped_character
    { store_string_char (char_for_character (Lexing.lexeme_char lexbuf 1));
      string lexbuf }
(*
  | escaped_decimal_code
    { store_string_char (char_for_decimal_code lexbuf 1);
      string lexbuf }
  | escaped_hexadecimal_code
    { store_string_char (char_for_hexadecimal_code lexbuf 2);
      string lexbuf }
  | "\\%"
    { store_string_char '%';
      string lexbuf }
 *)
  | '\\' _
    { raise
        (Error
           (Illegal_escape (Lexing.lexeme lexbuf),
            lexbuf.lex_start_p,
            lexbuf.lex_curr_p)) }
  | '\"' whites newline whites '\"'
    { incr_line_num lexbuf;
      string lexbuf }
  | eof
    { match !string_start_pos with
      | Some (start_pos, end_pos) ->
        raise (Error (Unterminated_string, start_pos, end_pos))
      | _ -> assert false }
  | _
    { store_string_char (Lexing.lexeme_char lexbuf 0);
      string lexbuf }

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
