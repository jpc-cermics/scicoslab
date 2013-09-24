(***********************************************************************)
(*                                                                     *)
(*                           Simport                                   *)
(*                                                                     *)
(*          Pierre Weis, INRIA Rocquencourt                            *)
(*                                                                     *)
(*  Copyright 2010-2013,                                               *)
(*  Institut National de Recherche en Informatique et en Automatique.  *)
(*  All rights reserved.                                               *)
(*                                                                     *)
(*  This file is distributed under the terms of the BSD License.       *)
(*                                                                     *)
(***********************************************************************)

(* $Id$ *)

open Mdl_parser;;

let print_keyword ppf kwd =
  Format.fprintf ppf "KEYWORD %s" kwd
;;

let print_symbol ppf kwd =
  Format.fprintf ppf "SYMBOL '%s'" kwd
;;

let print_lexem ppf = function
  | EOF -> raise End_of_file
  | IDENT s -> Format.fprintf ppf "IDENT %s" s
  | BLOCKTYPENAME bt ->
    Format.fprintf ppf "BLOCKTYPENAME %s"
      (Mdl_block_types_print.string_of_block_type bt)
  | FLOAT s -> Format.fprintf ppf "FLOAT %s" s
  | INT s -> Format.fprintf ppf "INT %s" s
  | STRING s -> Format.fprintf ppf "STRING %S" s
  | MSTRING (s, []) -> Format.fprintf ppf "MSTRING %S" s
  | MSTRING (s, sl) ->
      let strings ppf =
        List.iter (Format.fprintf ppf "%S@ ") in
      Format.fprintf ppf
        "@[<v 2>MSTRING@ %S@ %a@]"
        s strings sl
  | BOOL s -> Format.fprintf ppf "BOOL %B" s
  | OPEN_PAREN -> print_symbol ppf "("
  | CLICKFCN -> print_symbol ppf "ClickFcn"
  | CLOSE_PAREN -> print_symbol ppf ")"
  | OPEN_BRACKET -> print_symbol ppf "["
  | CLOSE_BRACKET -> print_symbol ppf "]"
  | OPEN_BRACE -> print_symbol ppf "{"
  | CLOSE_BRACE -> print_symbol ppf "}"
  | COMMA -> print_symbol ppf ","
  | SEMICOLON -> print_symbol ppf ";"
  | CONNECTTYPE -> print_keyword ppf "ConnectType"
  | CUSTOMPROPERTY -> print_keyword ppf "CustomProperty"
  | LDATA -> print_keyword ppf "data"
  | UDATA -> print_keyword ppf "Data"
  | DATARECORD -> print_keyword ppf "DataRecord"
  | DATATYPE -> print_keyword ppf "DataType"
  | DOLLAR_CLASSNAME -> print_keyword ppf "$ClassName"
  | DOLLAR_BACKUPCLASS -> print_keyword ppf "$BackupClass"
  | DOLLAR_OBJECTID -> print_keyword ppf "$ObjectId"
  | DOLLAR_PROPNAME -> print_keyword ppf "$PropName"
  | ANNOTATION -> print_keyword ppf "Annotation"
  | ANNOTATIONDEFAULTS -> print_keyword ppf "AnnotationDefaults"
  | ARRAY -> print_keyword ppf "Array"
  | BACKGROUNDCOLOR -> print_keyword ppf "BackgroundColor"
  | BLOCK -> print_keyword ppf "Block"
  | BLOCKDEFAULTS -> print_keyword ppf "BlockDefaults"
  | BLOCKINTERFACES -> print_keyword ppf "BlockInterfaces"
  | BLOCKMIRROR -> print_keyword ppf "BlockMirror"
  | BLOCKPARAMETERDEFAULTS -> print_keyword ppf "BlockParameterDefaults"
  | BLOCKROTATION -> print_keyword ppf "BlockRotation"
  | BLOCKTYPE -> print_keyword ppf "BlockType"
  | BRANCH -> print_keyword ppf "Branch"
  | CHART -> print_keyword ppf "chart"
  | COLON -> print_keyword ppf ":"
  | DIMENSION -> print_keyword ppf "Dimension"
  | DOT -> print_symbol ppf "."
  | DROPSHADOW -> print_symbol ppf "DropShadow"
  | DSTBLOCK -> print_keyword ppf "DstBlock"
  | DSTPORT -> print_keyword ppf "DstPort"
  | ENABLE -> print_keyword ppf "enable"
  | ENABLEPORT -> print_keyword ppf "Enableport"
  | ENUMSTRPAIRS -> print_keyword ppf "EnumStrPairs"
  | EVENT -> print_keyword ppf "event"
  | FONTANGLE -> print_keyword ppf "FontAngle"
  | FONTNAME -> print_keyword ppf "FontName"
  | FONTSIZE -> print_keyword ppf "FontSize"
  | FONTWEIGHT -> print_keyword ppf "FontWeight"
  | FOREGROUNDCOLOR -> print_keyword ppf "ForegroundColor"
  | GRAPHICALINTERFACE -> print_keyword ppf "GraphicalInterface"
  | HORIZONTALALIGNMENT -> print_keyword ppf "HorizontalAlignment"
  | INPORT -> print_keyword ppf "Inport"
  | INTERFACENAME -> print_keyword ppf "InterfaceName"
  | INTERPRETER -> print_keyword ppf "Interpreter"
  | INSTANCE -> print_keyword ppf "Instance"
  | JUNCTION -> print_keyword ppf "junction"
  | LABELS -> print_keyword ppf "Labels"
  | LIBRARY -> print_keyword ppf "Library"
  | LINE -> print_keyword ppf "Line"
  | LINETYPE -> print_keyword ppf "LineType"
  | LINEDEFAULTS -> print_keyword ppf "LineDefaults"
  | LIST -> print_keyword ppf "List"
  | LISTTYPE -> print_keyword ppf "ListType"
  | MACHINE -> print_keyword ppf "machine"
  | MASKDEFAULTS -> print_keyword ppf "MaskDefaults"
  | MASKPARAMETERDEFAULTS -> print_keyword ppf "MaskParameterDefaults"
  | MATDATA -> print_keyword ppf "MatData"
  | MATSTRUCT -> print_keyword ppf "MATStruct"
  | MODEL -> print_keyword ppf "Model"
  | NAME -> print_keyword ppf "Name"
  | NAMEPLACEMENT -> print_keyword ppf "NamePlacement"
  | NUMRECORDS -> print_keyword ppf "NumRecords"
  | NUMROOTINPORTS -> print_keyword ppf "NumRootInports"
  | NUMROOTOUTPORTS -> print_keyword ppf "NumRootOutports"
  | NUMROOTTRIGPORTS -> print_keyword ppf "NumRootTrigports"
  | ORIENTATION -> print_keyword ppf "Orientation"
  | OBJECT -> print_keyword ppf "Object"
  | OUTPORT -> print_keyword ppf "Outport"
  | BLOCKINTERFACEPARAMETERS ->
    print_keyword ppf "BlockInterfaceParameters"
  | POINTS -> print_keyword ppf "Points"
  | PORT -> print_keyword ppf "Port"
  | PORTNUMBER -> print_keyword ppf "PortNumber"
  | PORTS -> print_keyword ppf "Ports"
  | POSITION -> print_keyword ppf "Position"
  | PROPNAME -> print_keyword ppf "PropName"
  | CONFIGSET -> print_keyword ppf "ConfigSet"
  | SHOWNAME -> print_keyword ppf "ShowName"
  | SID -> print_keyword ppf "SID"
  | SOURCEBLOCK -> print_keyword ppf "SourceBlock"
  | SOURCETYPE -> print_keyword ppf "SourceType"
  | SRCBLOCK -> print_keyword ppf "SrcBlock"
  | SRCPORT -> print_keyword ppf "SrcPort"
  | STATE -> print_keyword ppf "state"
  | STATEFLOW -> print_keyword ppf "Stateflow"
  | STR -> print_keyword ppf "String"
  | SYSTEM -> print_keyword ppf "System"
  | TAG -> print_keyword ppf "Tag"
  | TARGET -> print_keyword ppf "target"
  | TRANSITION -> print_keyword ppf "transition"
  | TREATASATOMICUNIT -> print_keyword ppf "TreatAsAtomicUnit"
  | TRIGGER -> print_keyword ppf "trigger"
  | TRIGPORT -> print_keyword ppf "Trigport"
  | TYPE -> print_keyword ppf "Type"
  | USEDISPLAYTEXTASCLICKCALLBACK ->
    print_keyword ppf "UseDisplayTextAsClickCallBack"
  | VALUE ->  print_keyword ppf "VALUE"
  | VENDOR s ->  Format.fprintf ppf "VENDOR %S" s
  | VERTICALALIGNMENT -> print_keyword ppf "VerticalAlignment"
  | WSMATLABCODE -> print_keyword ppf "WSMATLABCode"
  | WSMCODE -> print_keyword ppf "WSMCode"
  | WSMATFILENAME -> print_keyword ppf "WSMATFileName"
  | WSSOURCEFILENAME -> print_keyword ppf "WSSOURCEFileName"
  | WSDATASOURCE -> print_keyword ppf "WSDataSource"
  | WSMDLFILEDATA -> print_keyword ppf "WSMdlFileData"
  | LOCATION -> print_keyword ppf "Location"
  | TEXT -> print_keyword ppf "Text"
  | TEXMODE -> print_keyword ppf "TeXMode"
  | ZORDER -> print_keyword ppf "ZOrder"
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
