(* Beginning of ocamlprintc-3.3+dev4 generated code *)

let print_token ppf = function
  | Xml_parser.Eof -> Format.fprintf ppf "%s" "Eof"
  | Xml_parser.OpenConditionalSect ->
    Format.fprintf ppf "%s" "OpenConditionalSect"
  | Xml_parser.CloseConditionalSect ->
    Format.fprintf ppf "%s" "CloseConditionalSect"
  | Xml_parser.OpenBracket -> Format.fprintf ppf "%s" "OpenBracket"
  | Xml_parser.CloseBracket -> Format.fprintf ppf "%s" "CloseBracket"
  | Xml_parser.OpenParen -> Format.fprintf ppf "%s" "OpenParen"
  | Xml_parser.CloseParen -> Format.fprintf ppf "%s" "CloseParen"
  | Xml_parser.CloseParenQuestion ->
    Format.fprintf ppf "%s" "CloseParenQuestion"
  | Xml_parser.CloseParenStar -> Format.fprintf ppf "%s" "CloseParenStar"
  | Xml_parser.CloseParenPlus -> Format.fprintf ppf "%s" "CloseParenPlus"
  | Xml_parser.Question -> Format.fprintf ppf "%s" "Question"
  | Xml_parser.Star -> Format.fprintf ppf "%s" "Star"
  | Xml_parser.Plus -> Format.fprintf ppf "%s" "Plus"
  | Xml_parser.Slash -> Format.fprintf ppf "%s" "Slash"
  | Xml_parser.Eq -> Format.fprintf ppf "%s" "Eq"
  | Xml_parser.Comma -> Format.fprintf ppf "%s" "Comma"
  | Xml_parser.Bar -> Format.fprintf ppf "%s" "Bar"
  | Xml_parser.XmlDeclStart -> Format.fprintf ppf "%s" "XmlDeclStart"
  | Xml_parser.XmlDeclEnd -> Format.fprintf ppf "%s" "XmlDeclEnd"
  | Xml_parser.ExternalIDSystem s ->
    Format.fprintf ppf "@[<1>%s@ " "ExternalIDSystem";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Xml_parser.ExternalIDPublic (s, s0) ->
    Format.fprintf ppf "@[<1>%s@ " "ExternalIDPublic";
    Format.fprintf ppf "%,@[<1>(@,"; Lib_print.print_quoted_string ppf s;
    Format.fprintf ppf "%,,@ "; Lib_print.print_quoted_string ppf s0;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"
  | Xml_parser.PublicID s ->
    Format.fprintf ppf "@[<1>%s@ " "PublicID";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Xml_parser.NameEmpty -> Format.fprintf ppf "%s" "NameEmpty"
  | Xml_parser.NameAny -> Format.fprintf ppf "%s" "NameAny"
  | Xml_parser.PCDATA -> Format.fprintf ppf "%s" "PCDATA"
  | Xml_parser.CDATA -> Format.fprintf ppf "%s" "CDATA"
  | Xml_parser.ID -> Format.fprintf ppf "%s" "ID"
  | Xml_parser.IDREF -> Format.fprintf ppf "%s" "IDREF"
  | Xml_parser.IDREFS -> Format.fprintf ppf "%s" "IDREFS"
  | Xml_parser.ENTITY -> Format.fprintf ppf "%s" "ENTITY"
  | Xml_parser.ENTITIES -> Format.fprintf ppf "%s" "ENTITIES"
  | Xml_parser.NMTOKEN -> Format.fprintf ppf "%s" "NMTOKEN"
  | Xml_parser.NMTOKENS -> Format.fprintf ppf "%s" "NMTOKENS"
  | Xml_parser.REQUIRED -> Format.fprintf ppf "%s" "REQUIRED"
  | Xml_parser.IMPLIED -> Format.fprintf ppf "%s" "IMPLIED"
  | Xml_parser.FIXED -> Format.fprintf ppf "%s" "FIXED"
  | Xml_parser.INCLUDE -> Format.fprintf ppf "%s" "INCLUDE"
  | Xml_parser.Ignore s ->
    Format.fprintf ppf "@[<1>%s@ " "Ignore";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Xml_parser.VersionInfo s ->
    Format.fprintf ppf "@[<1>%s@ " "VersionInfo";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Xml_parser.EncodingDecl s ->
    Format.fprintf ppf "@[<1>%s@ " "EncodingDecl";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Xml_parser.SDDecl b ->
    Format.fprintf ppf "@[<1>%s@ " "SDDecl"; Lib_print.print_bool ppf b;
    Format.fprintf ppf "%,@]"
  | Xml_parser.NDataDecl s ->
    Format.fprintf ppf "@[<1>%s@ " "NDataDecl";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Xml_parser.AttlistName s ->
    Format.fprintf ppf "@[<1>%s@ " "AttlistName";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Xml_parser.Space s ->
    Format.fprintf ppf "@[<1>%s@ " "Space";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Xml_parser.Comment s ->
    Format.fprintf ppf "@[<1>%s@ " "Comment";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Xml_parser.NotationName s ->
    Format.fprintf ppf "@[<1>%s@ " "NotationName";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Xml_parser.GEDeclName s ->
    Format.fprintf ppf "@[<1>%s@ " "GEDeclName";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Xml_parser.PEDeclName s ->
    Format.fprintf ppf "@[<1>%s@ " "PEDeclName";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Xml_parser.SystemLiteral s ->
    Format.fprintf ppf "@[<1>%s@ " "SystemLiteral";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Xml_parser.PEReference s ->
    Format.fprintf ppf "@[<1>%s@ " "PEReference";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Xml_parser.CharRef i ->
    Format.fprintf ppf "@[<1>%s@ " "CharRef";
    Lib_print.print_quoted_int32 ppf i; Format.fprintf ppf "%,@]"
  | Xml_parser.EntityRef s ->
    Format.fprintf ppf "@[<1>%s@ " "EntityRef";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Xml_parser.CData s ->
    Format.fprintf ppf "@[<1>%s@ " "CData";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Xml_parser.CharData s ->
    Format.fprintf ppf "@[<1>%s@ " "CharData";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Xml_parser.NDataName s ->
    Format.fprintf ppf "@[<1>%s@ " "NDataName";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Xml_parser.FirstSTag (s, t_s_x_a_l) ->
    Format.fprintf ppf "@[<1>%s@ " "FirstSTag";
    Format.fprintf ppf "%,@[<1>(@,"; Lib_print.print_quoted_string ppf s;
    Format.fprintf ppf "%,,@ ";
    Lib_print.print_List
     ((fun ppf (s0, x_a) ->
       Format.fprintf ppf "%,@[<1>(@,"; Lib_print.print_quoted_string ppf s0;
       Format.fprintf ppf "%,,@ "; Xml_ast_print.print_att_value ppf x_a;
       Format.fprintf ppf "%,@,)@]")
     ) ppf t_s_x_a_l;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"
  | Xml_parser.FirstEmptyElemTag (s, t_s_x_a_l) ->
    Format.fprintf ppf "@[<1>%s@ " "FirstEmptyElemTag";
    Format.fprintf ppf "%,@[<1>(@,"; Lib_print.print_quoted_string ppf s;
    Format.fprintf ppf "%,,@ ";
    Lib_print.print_List
     ((fun ppf (s0, x_a) ->
       Format.fprintf ppf "%,@[<1>(@,"; Lib_print.print_quoted_string ppf s0;
       Format.fprintf ppf "%,,@ "; Xml_ast_print.print_att_value ppf x_a;
       Format.fprintf ppf "%,@,)@]")
     ) ppf t_s_x_a_l;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"
  | Xml_parser.STag (s, t_s_x_a_l) ->
    Format.fprintf ppf "@[<1>%s@ " "STag"; Format.fprintf ppf "%,@[<1>(@,";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,,@ ";
    Lib_print.print_List
     ((fun ppf (s0, x_a) ->
       Format.fprintf ppf "%,@[<1>(@,"; Lib_print.print_quoted_string ppf s0;
       Format.fprintf ppf "%,,@ "; Xml_ast_print.print_att_value ppf x_a;
       Format.fprintf ppf "%,@,)@]")
     ) ppf t_s_x_a_l;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"
  | Xml_parser.EmptyElemTag (s, t_s_x_a_l) ->
    Format.fprintf ppf "@[<1>%s@ " "EmptyElemTag";
    Format.fprintf ppf "%,@[<1>(@,"; Lib_print.print_quoted_string ppf s;
    Format.fprintf ppf "%,,@ ";
    Lib_print.print_List
     ((fun ppf (s0, x_a) ->
       Format.fprintf ppf "%,@[<1>(@,"; Lib_print.print_quoted_string ppf s0;
       Format.fprintf ppf "%,,@ "; Xml_ast_print.print_att_value ppf x_a;
       Format.fprintf ppf "%,@,)@]")
     ) ppf t_s_x_a_l;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"
  | Xml_parser.ETag s ->
    Format.fprintf ppf "@[<1>%s@ " "ETag";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Xml_parser.Name s ->
    Format.fprintf ppf "@[<1>%s@ " "Name";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Xml_parser.Nmtoken s ->
    Format.fprintf ppf "@[<1>%s@ " "Nmtoken";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Xml_parser.DocTypeName s ->
    Format.fprintf ppf "@[<1>%s@ " "DocTypeName";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Xml_parser.ElementName s ->
    Format.fprintf ppf "@[<1>%s@ " "ElementName";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Xml_parser.PI (s, s0) ->
    Format.fprintf ppf "@[<1>%s@ " "PI"; Format.fprintf ppf "%,@[<1>(@,";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,,@ ";
    Lib_print.print_quoted_string ppf s0; Format.fprintf ppf "%,@,)@]";
    Format.fprintf ppf "%,@]"
;;

(* End of ocamlprintc-3.3+dev4 generated code *)
