function scs_m=%subsystem_2()
    scs_m=instantiate_diagram()
    scs_m=set_diag_bkgcolor(scs_m,8)
    scs_m = set_diag_3D(scs_m,1)
    scs_m = set_diagram_location(scs_m,[478,336,772,550],1)
    scs_m = set_diagram_name(scs_m,"Lddif1")
    %blk=instantiate_block("IN_f")
    %exprs=["1","-1","-1"]
    %blk=set_block_parameters(%blk,%exprs)
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,0)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,"y, z")
    %blk=set_block_orig(%blk,[10,164])
    %blk=set_block_sz(%blk,[20,20])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("EXPRESSION")
    %blk=set_block_parameters(%blk,["1";"u1(n*m+n*n+m)";"0"])
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,"Fcn")
    %blk=set_block_orig(%blk,[145,70])
    %blk=set_block_sz(%blk,[50,18])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("SUPER_f")
    %blk.graphics.gr_i(1)=" "
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_orig(%blk,[55,164])
    %blk=set_block_sz(%blk,[50,20])
    %blk=set_block_theta(%blk,0)
    %context=...
        ["//   S-Function";
        "FunctionName=""lddif_s""";
        "Parameters=""m, n, L, d, poc, kov, ts""";
        "SFunctionModules=""''''''''"""]
    scsm1=instantiate_diagram()
    scsm1 = set_diagram_name(scsm1,"LDDIF")
    scsm1=set_diagram_context(scsm1,%context)
    %blk1=instantiate_block("IN_f")
    %exprs=["1","-1","-1"]
    %blk1=set_block_parameters(%blk1,%exprs)
    %blk1=set_block_orig(%blk1,[10,30])
    %blk1=set_block_sz(%blk1,[15,10])
    [scsm1,%l] = add_block(scsm1,%blk1)
    %blk1=instantiate_block("OUT_f")
    %exprs="1"
    %blk1=set_block_parameters(%blk1,%exprs)
    %blk1=set_block_orig(%blk1,[350,30])
    %blk1=set_block_sz(%blk1,[15,10])
    [scsm1,%l] = add_block(scsm1,%blk1)
    %blk=fill_superblock(%blk,scsm1)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("SUPER_f")
    %blk.graphics.gr_i(1)=" "
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_orig(%blk,[145,122])
    %blk=set_block_sz(%blk,[60,24])
    %blk=set_block_theta(%blk,0)
    %context=...
        ["//   Selector";
        "NumberOfDimensions="": """"string""""""";
        "IndexMode=""One-based""";
        "IndexOptionArray="": """"matrix""""""";
        "IndexParamArray="": """"matrix""""""";
        "OutputSizeArray="": """"matrix""""""";
        "InputPortWidth=""n*m+n*n+m""";
        "SampleTime="": """"string""""""";
        "IndexOptions="": """"string""""""";
        "Indices="": """"string""""""";
        "OutputSizes="": """"string"""""""]
    scsm1=instantiate_diagram()
    scsm1 = set_diagram_name(scsm1,"Selector2")
    scsm1=set_diagram_context(scsm1,%context)
    %blk1=instantiate_block("IN_f")
    %exprs=["1","-1","-1"]
    %blk1=set_block_parameters(%blk1,%exprs)
    %blk1=set_block_orig(%blk1,[10,30])
    %blk1=set_block_sz(%blk1,[15,10])
    [scsm1,%l] = add_block(scsm1,%blk1)
    %blk1=instantiate_block("OUT_f")
    %exprs="1"
    %blk1=set_block_parameters(%blk1,%exprs)
    %blk1=set_block_orig(%blk1,[350,30])
    %blk1=set_block_sz(%blk1,[15,10])
    [scsm1,%l] = add_block(scsm1,%blk1)
    %blk=fill_superblock(%blk,scsm1)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("SUPER_f")
    %blk.graphics.gr_i(1)=" "
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_orig(%blk,[145,162])
    %blk=set_block_sz(%blk,[60,24])
    %blk=set_block_theta(%blk,0)
    %context=...
        ["//   Selector";
        "NumberOfDimensions="": """"string""""""";
        "IndexMode=""One-based""";
        "IndexOptionArray="": """"matrix""""""";
        "IndexParamArray="": """"matrix""""""";
        "OutputSizeArray="": """"matrix""""""";
        "InputPortWidth=""n*m+n*n+m""";
        "SampleTime="": """"string""""""";
        "IndexOptions="": """"string""""""";
        "Indices="": """"string""""""";
        "OutputSizes="": """"string"""""""]
    scsm1=instantiate_diagram()
    scsm1 = set_diagram_name(scsm1,"Selector3")
    scsm1=set_diagram_context(scsm1,%context)
    %blk1=instantiate_block("IN_f")
    %exprs=["1","-1","-1"]
    %blk1=set_block_parameters(%blk1,%exprs)
    %blk1=set_block_orig(%blk1,[10,30])
    %blk1=set_block_sz(%blk1,[15,10])
    [scsm1,%l] = add_block(scsm1,%blk1)
    %blk1=instantiate_block("OUT_f")
    %exprs="1"
    %blk1=set_block_parameters(%blk1,%exprs)
    %blk1=set_block_orig(%blk1,[350,30])
    %blk1=set_block_sz(%blk1,[15,10])
    [scsm1,%l] = add_block(scsm1,%blk1)
    %blk=fill_superblock(%blk,scsm1)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("OUT_f")
    %exprs="1"
    %blk=set_block_parameters(%blk,%exprs)
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,0)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,"theta")
    %blk=set_block_orig(%blk,[230,163])
    %blk=set_block_sz(%blk,[20,22])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("OUT_f")
    %exprs="2"
    %blk=set_block_parameters(%blk,%exprs)
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,0)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,"covariance\nmatrix")
    %blk=set_block_orig(%blk,[230,123])
    %blk=set_block_sz(%blk,[20,22])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("OUT_f")
    %exprs="3"
    %blk=set_block_parameters(%blk,%exprs)
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,0)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,"prediction\nerror")
    %blk=set_block_orig(%blk,[230,68])
    %blk=set_block_sz(%blk,[20,22])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("SPLIT_f")
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,2)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_orig(%blk,[%nan,%nan])
    %blk=set_block_sz(%blk,[0,0])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("SPLIT_f")
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,2)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_orig(%blk,[%nan,%nan])
    %blk=set_block_sz(%blk,[0,0])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    scs_m = add_explicit_link(scs_m,[2,1],[8,1],[])
    scs_m = add_explicit_link(scs_m,[5,1],[6,1],[])
    scs_m = add_explicit_link(scs_m,[4,1],[7,1],[])
    scs_m = add_explicit_link(scs_m,[3,1],[9,1],[10,0])
    scs_m = add_explicit_link(scs_m,[9,1],[10,1],[0,-40])
    scs_m = add_explicit_link(scs_m,[10,1],[2,1],[0,-55])
    scs_m = add_explicit_link(scs_m,[10,2],[4,1],[])
    scs_m = add_explicit_link(scs_m,[9,2],[5,1],[])
    scs_m = add_explicit_link(scs_m,[1,1],[3,1],[])
endfunction
   
function scs_m=%subsystem_1()
    scs_m=instantiate_diagram()
    scs_m=set_diag_bkgcolor(scs_m,8)
    scs_m = set_diag_3D(scs_m,1)
    scs_m = set_diagram_location(scs_m,[237,176,526,339],1)
    scs_m = set_diagram_name(scs_m,"Continuous Filter")
    %blk=instantiate_block("IN_f")
    %exprs=["1","-1","-1"]
    %blk=set_block_parameters(%blk,%exprs)
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,0)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,"y")
    %blk=set_block_orig(%blk,[20,118])
    %blk=set_block_sz(%blk,[20,20])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("IN_f")
    %exprs=["2","-1","-1"]
    %blk=set_block_parameters(%blk,%exprs)
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,0)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,"u")
    %blk=set_block_orig(%blk,[20,53])
    %blk=set_block_sz(%blk,[20,20])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("CLSS")
    %exprs=["Au";"Bu";"Cu";"Du";"scale_IC(0,Au)"]
    %blk=set_block_parameters(%blk,%exprs)
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,"Continuous filter - u")
    %blk=set_block_orig(%blk,[60,42])
    %blk=set_block_sz(%blk,[105,42])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("CLSS")
    %exprs=["Ay";"By";"Cy";"Dy";"scale_IC(0,Ay)"]
    %blk=set_block_parameters(%blk,%exprs)
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,"Continuous filter - y")
    %blk=set_block_orig(%blk,[60,107])
    %blk=set_block_sz(%blk,[105,42])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("MUX")
    %exprs="2"
    %blk=set_block_parameters(%blk,%exprs)
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,2)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_orig(%blk,[210,74])
    %blk=set_block_sz(%blk,[5,33])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("OUT_f")
    %exprs="1"
    %blk=set_block_parameters(%blk,%exprs)
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,0)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,"y, z")
    %blk=set_block_orig(%blk,[255,78])
    %blk=set_block_sz(%blk,[20,20])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    scs_m = add_explicit_link(scs_m,[1,1],[4,1],[])
    scs_m = add_explicit_link(scs_m,[2,1],[3,1],[])
    scs_m = add_explicit_link(scs_m,[4,1],[5,1],[15,0;0,-30])
    scs_m = add_explicit_link(scs_m,[3,1],[5,2],[15,0;0,20])
    scs_m = add_explicit_link(scs_m,[5,1],[6,1],[])
endfunction
   
function scs_m=%subsystem_0()
    scs_m=instantiate_diagram()
    scs_m=set_diag_bkgcolor(scs_m,8)
    scs_m = set_diag_3D(scs_m,1)
    scs_m = set_diagram_location(scs_m,[437,226,1197,553],1)
    scs_m = set_diagram_name(scs_m,"ad035s")
    %blk=instantiate_block("SUPER_f")
    %blk.graphics.gr_i(1)=" "
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,2)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%f)
    %blk=set_block_ident(%blk,"Continuous Filter")
    %blk=set_block_orig(%blk,[400,187])
    %blk=set_block_sz(%blk,[55,75])
    %blk=set_block_theta(%blk,0)
    %blk=fill_superblock(%blk,%subsystem_1())
    %context=..
    [" ";
    "// Display mode";
    "mode(0);";
    " ";
    "// Display warning for floating point exception";
    "ieee(1);";
    " ";
    "// State-space realisation of continuous-time MIMO filters";
    "//";
    "// Input:";
    "//    y1(t), ..., yn(t), u1(t), ..., um(t)";
    "// Output:";
    "//    y(t), y''''(t), y''''''''(t) ..., u(t), u''''(t), ...";
    " ";
    "// Calculation of the denominator with multiple time constant tc";
    " ";
    "// !! L.10: Unknown function par not converted, original calling sequence used";
    "in = par(1);// !! L.10: Unknown function par not converted, original calling sequence used";
    "out = par(2);";
    "den = 1;";
    "// ! L.12: mtlb(men) can be replaced by men() or men whether men is an M-file or not";
    " ";
    "for i = mtlb_imp(1,mtlb(men))";
    "  // ! L.13: mtlb(tc) can be replaced by tc() or tc whether tc is an M-file or not";
    "  den = clean(convol([mtlb(tc),1],den));";
    "end;";
    "// ! L.15: mtlb(men) can be replaced by men() or men whether men is an M-file or not";
    "%v0 = den(mtlb_imp(2,mtlb_a(mtlb(men),1)))/den(1);a = %v0(:,$:-1:1);";
    " ";
    "// State-space realisation of the output filter";
    " ";
    "// ! L.19: mtlb(men) can be replaced by men() or men whether men is an M-file or not";
    "// ! L.19: real(out*mtlb_s(mtlb(men),1)) may be replaced by:";
    "// !    --> out*mtlb_s(mtlb(men),1) if out*mtlb_s(mtlb(men),1) is Real";
    "// ! L.19: real(out) may be replaced by:";
    "// !    --> out if out is Real";
    "A0 = zeros(real(out*mtlb_s(mtlb(men),1)),real(out));";
    "// ! L.20: mtlb(men) can be replaced by men() or men whether men is an M-file or not";
    "// ! L.20: real(out*mtlb_s(mtlb(men),1)) may be replaced by:";
    "// !    --> out*mtlb_s(mtlb(men),1) if out*mtlb_s(mtlb(men),1) is Real";
    "A1 = mtlb_eye(out*mtlb_s(mtlb(men),1));";
    "// ! L.21: mtlb(men) can be replaced by men() or men whether men is an M-file or not";
    " ";
    "for i = mtlb_imp(1,mtlb(men))";
    "  // ! L.22: real(out) may be replaced by:";
    "  // !    --> out if out is Real";
    "  A2(mtlb_imp(1,out),mtlb_imp(mtlb_a(out*(i-1),1),i*out)) = -a(i)*mtlb_eye(out);";
    "end;";
    "Ay = [A0,A1;A2];";
    "// ! L.25: mtlb(men) can be replaced by men() or men whether men is an M-file or not";
    "// ! L.25: real(out*mtlb_s(mtlb(men),1)) may be replaced by:";
    "// !    --> out*mtlb_s(mtlb(men),1) if out*mtlb_s(mtlb(men),1) is Real";
    "// ! L.25: real(out) may be replaced by:";
    "// !    --> out if out is Real";
    "B0 = zeros(real(out*mtlb_s(mtlb(men),1)),real(out));";
    "// ! L.26: real(out) may be replaced by:";
    "// !    --> out if out is Real";
    "// ! L.26: real(out) may be replaced by:";
    "// !    --> out if out is Real";
    "B1 = eye(real(out),real(out));";
    "By = [B0;B1];";
    " ";
    "// ! L.29: mtlb(men) can be replaced by men() or men whether men is an M-file or not";
    "// ! L.29: real(mtlb_a(out*mtlb_s(mtlb(men),1),out)) may be replaced by:";
    "// !    --> mtlb_a(out*mtlb_s(mtlb(men),1),out) if mtlb_a(out*mtlb_s(mtlb(men),1),out) is Real";
    "C0 = -mtlb_eye(mtlb_a(out*mtlb_s(mtlb(men),1),out));// ! L.29: real(out) may be replaced by:";
    "// !    --> out if out is Real";
    "C0(mtlb_imp(1,out),mtlb_imp(1,out)) = mtlb_eye(out);";
    "// ! L.30: mtlb(men) can be replaced by men() or men whether men is an M-file or not";
    " ";
    "for i = mtlb_imp(1,mtlb(men))";
    "  // ! L.31: real(out) may be replaced by:";
    "  // !    --> out if out is Real";
    "  C1(mtlb_imp(1,out),mtlb_imp(mtlb_a(out*(i-1),1),i*out)) = a(i)*mtlb_eye(out);";
    "end;";
    "Cy = [C0;C1]/den(1);";
    "// ! L.34: real(out) may be replaced by:";
    "// !    --> out if out is Real";
    "// ! L.34: real(out) may be replaced by:";
    "// !    --> out if out is Real";
    "Dy = -[zeros(real(out),real(out));By]/den(1);";
    " ";
    "// State-space realisation of the input filter";
    " ";
    "// ! L.38: mtlb(men) can be replaced by men() or men whether men is an M-file or not";
    "// ! L.38: real(in*mtlb_s(mtlb(men),1)) may be replaced by:";
    "// !    --> in*mtlb_s(mtlb(men),1) if in*mtlb_s(mtlb(men),1) is Real";
    "// ! L.38: real(in) may be replaced by:";
    "// !    --> in if in is Real";
    "a0 = zeros(real(in*mtlb_s(mtlb(men),1)),real(in));";
    "// ! L.39: mtlb(men) can be replaced by men() or men whether men is an M-file or not";
    "// ! L.39: real(in*mtlb_s(mtlb(men),1)) may be replaced by:";
    "// !    --> in*mtlb_s(mtlb(men),1) if in*mtlb_s(mtlb(men),1) is Real";
    "a1 = mtlb_eye(in*mtlb_s(mtlb(men),1));";
    "// ! L.40: mtlb(men) can be replaced by men() or men whether men is an M-file or not";
    " ";
    "for i = mtlb_imp(1,mtlb(men))";
    "  // ! L.41: real(in) may be replaced by:";
    "  // !    --> in if in is Real";
    "  a2(mtlb_imp(1,in),mtlb_imp(mtlb_a(in*(i-1),1),i*in)) = -a(i)*mtlb_eye(in);";
    "end;";
    "Au = [a0,a1;a2];";
    "// ! L.44: mtlb(men) can be replaced by men() or men whether men is an M-file or not";
    "// ! L.44: real(in*mtlb_s(mtlb(men),1)) may be replaced by:";
    "// !    --> in*mtlb_s(mtlb(men),1) if in*mtlb_s(mtlb(men),1) is Real";
    "// ! L.44: real(in) may be replaced by:";
    "// !    --> in if in is Real";
    "b0 = zeros(real(in*mtlb_s(mtlb(men),1)),real(in));";
    "// ! L.45: real(in) may be replaced by:";
    "// !    --> in if in is Real";
    "// ! L.45: real(in) may be replaced by:";
    "// !    --> in if in is Real";
    "b1 = eye(real(in),real(in));";
    "Bu = [b0;b1];";
    "// ! L.47: mtlb(cit) can be replaced by cit() or cit whether cit is an M-file or not";
    "// ! L.47: mtlb(men) can be replaced by men() or men whether men is an M-file or not";
    " ";
    "if mtlb_logic(mtlb(cit),""=="",mtlb(men)) then";
    "  // ! L.48: mtlb(cit) can be replaced by cit() or cit whether cit is an M-file or not";
    "  // ! L.48: real(mtlb_a(in*mtlb_s(mtlb(cit),1),in)) may be replaced by:";
    "  // !    --> mtlb_a(in*mtlb_s(mtlb(cit),1),in) if mtlb_a(in*mtlb_s(mtlb(cit),1),in) is Real";
    "  c0 = mtlb_eye(mtlb_a(in*mtlb_s(mtlb(cit),1),in));";
    "  // ! L.49: mtlb(cit) can be replaced by cit() or cit whether cit is an M-file or not";
    " ";
    "  for i = mtlb_imp(1,mtlb(cit))";
    "    // ! L.50: real(in) may be replaced by:";
    "    // !    --> in if in is Real";
    "    c1(mtlb_imp(1,in),mtlb_imp(mtlb_a(in*(i-1),1),i*in)) = -a(i)*mtlb_eye(in);";
    "  end;";
    "  Cu = [c0;c1]/den(1);";
    "  // ! L.53: mtlb(cit) can be replaced by cit() or cit whether cit is an M-file or not";
    "  // ! L.53: real(mtlb_a(in*mtlb_s(mtlb(cit),1),in)) may be replaced by:";
    "  // !    --> mtlb_a(in*mtlb_s(mtlb(cit),1),in) if mtlb_a(in*mtlb_s(mtlb(cit),1),in) is Real";
    "  // ! L.53: real(in) may be replaced by:";
    "  // !    --> in if in is Real";
    "  // ! L.53: real(in) may be replaced by:";
    "  // !    --> in if in is Real";
    "  Du = [zeros(real(mtlb_a(in*mtlb_s(mtlb(cit),1),in)),real(in));mtlb_eye(in)]/den(1);";
    "else";
    "  // ! L.55: mtlb(cit) can be replaced by cit() or cit whether cit is an M-file or not";
    "  // ! L.55: real(in*mtlb_a(mtlb(cit),1)) may be replaced by:";
    "  // !    --> in*mtlb_a(mtlb(cit),1) if in*mtlb_a(mtlb(cit),1) is Real";
    "  c0 = mtlb_eye(in*mtlb_a(mtlb(cit),1));";
    "  // ! L.56: mtlb(cit) can be replaced by cit() or cit whether cit is an M-file or not";
    "  // ! L.56: mtlb(men) can be replaced by men() or men whether men is an M-file or not";
    "  // ! L.56: mtlb(cit) can be replaced by cit() or cit whether cit is an M-file or not";
    "  // ! L.56: real(in*mtlb_a(mtlb(cit),1)) may be replaced by:";
    "  // !    --> in*mtlb_a(mtlb(cit),1) if in*mtlb_a(mtlb(cit),1) is Real";
    "  // ! L.56: real(mtlb_s(mtlb_s(mtlb(men),mtlb(cit)),1)*in) may be replaced by:";
    "  // !    --> mtlb_s(mtlb_s(mtlb(men),mtlb(cit)),1)*in if mtlb_s(mtlb_s(mtlb(men),mtlb(cit)),1)*in is Real";
    "  c1 = zeros(real(in*mtlb_a(mtlb(cit),1)),real(mtlb_s(mtlb_s(mtlb(men),mtlb(cit)),1)*in));";
    "  Cu = [c0,c1]/den(1);";
    "  // ! L.58: mtlb(cit) can be replaced by cit() or cit whether cit is an M-file or not";
    "  // ! L.58: real(in*mtlb_a(mtlb(cit),1)) may be replaced by:";
    "  // !    --> in*mtlb_a(mtlb(cit),1) if in*mtlb_a(mtlb(cit),1) is Real";
    "  // ! L.58: real(in) may be replaced by:";
    "  // !    --> in if in is Real";
    "  Du = zeros(real(in*mtlb_a(mtlb(cit),1)),real(in));";
    "end;"]
    %blk = set_superblock_context(%blk,%context)
    %params_values=["[2,2]";"[0]";"[1]";"[.5]"]
    %param_num=["par";"cit";"men";"tc"]
    %param_prompts=[" No. of inputs and outputs -  [in,out]:";" Numerator degree -  [dn]:";" Denominator degree -  [dd]:";" Time constant of the filter - [Tc]: "]
    %ptitle="C-filter:  Continuous filters \nAuthors: Lubos Cirka and Miroslav Fikar\n              1998 - 2006"
    %blk=create_mask(%blk,%params_values,%param_num,%param_prompts,%ptitle)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("CLSS")
    %exprs=["[0.000000 0.000000; 0.000000 0.000000]";"[-0.954998 0.296613; -0.296613 -0.954998]";"[1.850072 2.070503; -1.254067 -2.384020]";"[4.761906 -8.142857; -3.309525 6.690476]";"scale_IC(0,[0.000000 0.000000; 0.000000 0.000000])"]
    %blk=set_block_parameters(%blk,%exprs)
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,"Controller")
    %blk=set_block_orig(%blk,[180,90])
    %blk=set_block_sz(%blk,[60,34])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("MUX")
    %blk=set_block_parameters(%blk,"1")
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,0)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%f)
    %blk=set_block_ident(%blk,"Cov. matrix")
    %blk=set_block_orig(%blk,[230,212])
    %blk=set_block_sz(%blk,[20,20])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("SUPER_f")
    %blk.graphics.gr_i(1)=" "
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,3)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%f)
    %blk=set_block_ident(%blk,"Lddif1")
    %blk=set_block_orig(%blk,[320,181])
    %blk=set_block_sz(%blk,[60,82])
    %blk=set_block_theta(%blk,0)
    %blk=fill_superblock(%blk,%subsystem_2())
    %context=..
    [" ";
    "// Display mode";
    "mode(0);";
    " ";
    "// Display warning for floating point exception";
    "ieee(1);";
    " ";
    "// !! L.1: Unknown function par not converted, original calling sequence used";
    "n = par(1);// !! L.1: Unknown function par not converted, original calling sequence used";
    "m = par(2);"]
    %blk = set_superblock_context(%blk,%context)
    %params_values=["[4,2]";"[0.985]";"[0.01]";"[0 0 0 0 0 0 0 0]";"[10e6]";"ts"]
    %param_num=["par";"L";"d";"poc";"kov";"ts"]
    %param_prompts=[" No. of estimated parameters and outputs - [n,m]:";" Exponential forgetting - [L]:";" Bittanti''s correction - [d]:";" Initial parameter estimates - [theta(1) ... theta(n)]:";" Covariance matrix (see help, standard - [10e6]):";" Sampling period - [ts]:"]
    %ptitle="LDDIF: + Bittanti''s corrections \nAuthors: Lubos Cirka and Miroslav Fikar\n              1998 - 2004"
    %blk=create_mask(%blk,%params_values,%param_num,%param_prompts,%ptitle)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("MUX")
    %exprs="3"
    %blk=set_block_parameters(%blk,%exprs)
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,3)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_orig(%blk,[520,60])
    %blk=set_block_sz(%blk,[5,94])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("MUX")
    %blk=set_block_parameters(%blk,"1")
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,0)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%f)
    %blk=set_block_ident(%blk,"Pred. error")
    %blk=set_block_orig(%blk,[270,187])
    %blk=set_block_sz(%blk,[20,20])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("SUPER_f")
    %blk.graphics.gr_i(1)=" "
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,"Process")
    %blk=set_block_orig(%blk,[430,88])
    %blk=set_block_sz(%blk,[45,38])
    %blk=set_block_theta(%blk,0)
    %context=...
        ["//   LTI Block";"sys=""G""";"IC=""[0]"""]
    scsm1=instantiate_diagram()
    scsm1 = set_diagram_name(scsm1,"Process")
    scsm1=set_diagram_context(scsm1,%context)
    %blk1=instantiate_block("IN_f")
    %exprs=["1","-1","-1"]
    %blk1=set_block_parameters(%blk1,%exprs)
    %blk1=set_block_orig(%blk1,[10,30])
    %blk1=set_block_sz(%blk1,[15,10])
    [scsm1,%l] = add_block(scsm1,%blk1)
    %blk1=instantiate_block("OUT_f")
    %exprs="1"
    %blk1=set_block_parameters(%blk1,%exprs)
    %blk1=set_block_orig(%blk1,[350,30])
    %blk1=set_block_sz(%blk1,[15,10])
    [scsm1,%l] = add_block(scsm1,%blk1)
    %blk=fill_superblock(%blk,scsm1)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("SUPER_f")
    %blk.graphics.gr_i(1)=" "
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,0)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,"ST MIMO continuous\ncontroller design")
    %blk=set_block_orig(%blk,[195,117])
    %blk=set_block_sz(%blk,[30,60])
    %blk=set_block_theta(%blk,90)
    %context=...
        ["//   S-Function";
        "FunctionName=""st2i2ocon""";
        "Parameters=""ts""";
        "SFunctionModules=""''''''''"""]
    scsm1=instantiate_diagram()
    scsm1 = set_diagram_name(scsm1,"ST MIMO continuous\ncontroller design")
    scsm1=set_diagram_context(scsm1,%context)
    %blk1=instantiate_block("IN_f")
    %exprs=["1","-1","-1"]
    %blk1=set_block_parameters(%blk1,%exprs)
    %blk1=set_block_orig(%blk1,[10,30])
    %blk1=set_block_sz(%blk1,[15,10])
    [scsm1,%l] = add_block(scsm1,%blk1)
    %blk=fill_superblock(%blk,scsm1)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("CSCOPE")
    %exprs=["1 3 5 7 9 11 13 15";"-1";"[6,488]";"[434,310]";"[-25]";"[20]";"20";"20";"1";"Scope"]
    %blk=set_block_parameters(%blk,%exprs)
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,0)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,"Scope")
    %blk=set_block_orig(%blk,[580,91])
    %blk=set_block_sz(%blk,[30,32])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("STEP_FUNC")
    %exprs=["15";"[1 2]";"[1.5 2.5]"]
    %blk=set_block_parameters(%blk,%exprs)
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,0)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,"Step")
    %blk=set_block_orig(%blk,[15,92])
    %blk=set_block_sz(%blk,[30,30])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("SUMMATION")
    %blk=set_block_parameters(%blk,["1";"[1,-1]";"0"])
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,2)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_orig(%blk,[75,97])
    %blk=set_block_sz(%blk,[20,20])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("TOWS_c")
    %exprs=["10000";"data";"1"]
    %blk=set_block_parameters(%blk,%exprs)
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,0)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,"To Workspace")
    %blk=set_block_orig(%blk,[570,187])
    %blk=set_block_sz(%blk,[50,30])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("TOWS_c")
    %exprs=["10000";"param";"1"]
    %blk=set_block_parameters(%blk,%exprs)
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,0)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,"To Workspace1")
    %blk=set_block_orig(%blk,[565,277])
    %blk=set_block_sz(%blk,[50,30])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("SPLIT_f")
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,2)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_orig(%blk,[%nan,%nan])
    %blk=set_block_sz(%blk,[0,0])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("SPLIT_f")
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,2)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_orig(%blk,[%nan,%nan])
    %blk=set_block_sz(%blk,[0,0])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("SPLIT_f")
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,3)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_orig(%blk,[%nan,%nan])
    %blk=set_block_sz(%blk,[0,0])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("SPLIT_f")
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,2)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_orig(%blk,[%nan,%nan])
    %blk=set_block_sz(%blk,[0,0])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("SPLIT_f")
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,2)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_orig(%blk,[%nan,%nan])
    %blk=set_block_sz(%blk,[0,0])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("SPLIT_f")
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,2)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_orig(%blk,[%nan,%nan])
    %blk=set_block_sz(%blk,[0,0])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    scs_m = add_explicit_link(scs_m,[10,1],[14,1],[5,0])
    scs_m = add_explicit_link(scs_m,[14,1],[11,1],[])
    scs_m = add_explicit_link(scs_m,[14,2],[5,3],[0,-80;450,0])
    scs_m = add_explicit_link(scs_m,[11,1],[2,1],[])
    scs_m = add_explicit_link(scs_m,[4,2],[3,1],[])
    scs_m = add_explicit_link(scs_m,[4,3],[6,1],[])
    scs_m = add_explicit_link(scs_m,[4,1],[15,1],[-65,0])
    scs_m = add_explicit_link(scs_m,[15,1],[8,1],[-40,0])
    scs_m = add_explicit_link(scs_m,[15,2],[13,1],[0,45])
    scs_m = add_explicit_link(scs_m,[7,1],[16,1],[15,0])
    scs_m = add_explicit_link(scs_m,[16,1],[5,2],[])
    scs_m = add_explicit_link(scs_m,[16,2],[11,2],[0,-65;-410,0])
    scs_m = add_explicit_link(scs_m,[16,3],[1,1],[0,135])
    scs_m = add_explicit_link(scs_m,[5,1],[17,1],[15,0])
    scs_m = add_explicit_link(scs_m,[17,1],[12,1],[0,95])
    scs_m = add_explicit_link(scs_m,[17,2],[9,1],[])
    scs_m = add_explicit_link(scs_m,[1,1],[4,1],[])
    scs_m = add_explicit_link(scs_m,[2,1],[18,1],[165,0])
    scs_m = add_explicit_link(scs_m,[18,1],[7,1],[])
    scs_m = add_explicit_link(scs_m,[18,2],[19,1],[0,30;60,0])
    scs_m = add_explicit_link(scs_m,[19,1],[5,1],[])
    scs_m = add_explicit_link(scs_m,[19,2],[1,2],[])
endfunction
   
scsm1=%subsystem_0();
scsm1 = set_final_time(scsm1,25);
scsm1 = set_solver_parameters(scsm1,["auto";"1e-3";"auto";"25";"0";"1";"auto"]);
%workSpace=..
["_final_simulation_time=25;";
" ";
"// Display mode";
"mode(0);";
" ";
"// Display warning for floating point exception";
"ieee(1);";
" ";
"// ! L.1: mtlb(ad035init) can be replaced by ad035init() or ad035init whether ad035init is an M-file or not";
"// !! L.1: Unknown function ad035init not converted, original calling sequence used";
"ad035init"]
scsm1=set_model_workspace(scsm1,%workSpace);
scs_m=evaluate_model(scsm1,%scicos_context);
