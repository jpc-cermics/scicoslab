function scs_m=%subsystem_1()
    scs_m=instantiate_diagram()
    scs_m=set_diag_bkgcolor(scs_m,8)
    scs_m = set_diag_3D(scs_m,1)
    scs_m = set_diagram_location(scs_m,[98,267,744,691],1)
    scs_m = set_diagram_name(scs_m,"More Info")
endfunction
   
function scs_m=%subsystem_0()
    scs_m=instantiate_diagram()
    scs_m=set_diag_bkgcolor(scs_m,8)
    scs_m = set_diag_3D(scs_m,1)
    scs_m = set_diagram_location(scs_m,[12,82,657,428],1)
    scs_m = set_diagram_name(scs_m,"sldemo_tableplot")
    %blk=instantiate_block("DEMUX")
    %exprs="2"
    %blk=set_block_parameters(%blk,%exprs)
    %blk=set_block_bkgcolor(%blk,1)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,2)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_orig(%blk,[260,103])
    %blk=set_block_sz(%blk,[5,51])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("SUPER_f")
    %blk.graphics.gr_i(1)=" "
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,2)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,"Look-Up Table (n-D)")
    %blk=set_block_orig(%blk,[310,101])
    %blk=set_block_sz(%blk,[55,55])
    %blk=set_block_theta(%blk,0)
    %context=...
        ["//   Lookup_n-D";
        "NumberOfTableDimensions=""2""";
        "BreakpointsForDimension1=""one""";
        "BreakpointsForDimension2=""two""";
        "BreakpointsForDimension3=""[1:3]""";
        "BreakpointsForDimension4=""[1:3]""";
        "BreakpointsForDimension5=""[1:3]""";
        "BreakpointsForDimension6=""[1:3]""";
        "BreakpointsForDimension7=""[1:3]""";
        "BreakpointsForDimension8=""[1:3]""";
        "BreakpointsForDimension9=""[1:3]""";
        "BreakpointsForDimension10=""[1:3]""";
        "BreakpointsForDimension11=""[1:3]""";
        "BreakpointsForDimension12=""[1:3]""";
        "BreakpointsForDimension13=""[1:3]""";
        "BreakpointsForDimension14=""[1:3]""";
        "BreakpointsForDimension15=""[1:3]""";
        "BreakpointsForDimension16=""[1:3]""";
        "BreakpointsForDimension17=""[1:3]""";
        "BreakpointsForDimension18=""[1:3]""";
        "BreakpointsForDimension19=""[1:3]""";
        "BreakpointsForDimension20=""[1:3]""";
        "BreakpointsForDimension21=""[1:3]""";
        "BreakpointsForDimension22=""[1:3]""";
        "BreakpointsForDimension23=""[1:3]""";
        "BreakpointsForDimension24=""[1:3]""";
        "BreakpointsForDimension25=""[1:3]""";
        "BreakpointsForDimension26=""[1:3]""";
        "BreakpointsForDimension27=""[1:3]""";
        "BreakpointsForDimension28=""[1:3]""";
        "BreakpointsForDimension29=""[1:3]""";
        "BreakpointsForDimension30=""[1:3]""";
        "IndexSearchMethod=""Binary search""";
        "BeginIndexSearchUsingPreviousIndexResult=0";
        "UseOneInputPortForAllInputData=0";
        "Table=""tab''''""";
        "InterpMethod=""Linear""";
        "ExtrapMethod=""Linear""";
        "ProcessOutOfRangeInput=""None""";
        "UseLastTableValue=0";
        "SampleTime=""-1""";
        "InputSameDT=1";
        "OutMin=""[]""";
        "OutMax=""[]""";
        "OutDataTypeStr=""Inherit: Same as first input""";
        "LockScale=0";
        "RndMeth=""Floor""";
        "FractionDataTypeStr=""Inherit: Inherit via internal rule"""]
    scsm1=instantiate_diagram()
    scsm1 = set_diagram_name(scsm1,"Look-Up Table (n-D)")
    scsm1=set_diagram_context(scsm1,%context)
    %blk1=instantiate_block("IN_f")
    %exprs=["1","-1","-1"]
    %blk1=set_block_parameters(%blk1,%exprs)
    %blk1=set_block_orig(%blk1,[10,30])
    %blk1=set_block_sz(%blk1,[15,10])
    [scsm1,%l] = add_block(scsm1,%blk1)
    %blk1=instantiate_block("IN_f")
    %exprs=["2","-1","-1"]
    %blk1=set_block_parameters(%blk1,%exprs)
    %blk1=set_block_orig(%blk1,[10,60])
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
    %blk=set_block_nin(%blk,0)
    %blk=set_block_nout(%blk,0)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_orig(%blk,[580,303])
    %blk=set_block_sz(%blk,[24,23])
    %blk=set_block_theta(%blk,0)
    %blk=fill_superblock(%blk,%subsystem_1())
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("SUPER_f")
    %blk.graphics.gr_i(1)=" "
    scsm0=instantiate_diagram()
    scsm0=set_diag_bkgcolor(scsm0,8)
    scsm0 = set_diagram_location(scsm0,[399,94,1029,524],1.4)
    %context=..
    " "
    scsm0 = set_diagram_context(scsm0,%context)
    %blk0=instantiate_block("OUT_f")
    %blk0=set_block_bkgcolor(%blk0,8)
    %blk0=set_block_flip(%blk0,%t)
    %blk0=set_block_ident(%blk0,'")
    %blk0=set_block_orig(%blk0,[368.17067,208.41067])
    %blk0=set_block_sz(%blk0,[20,20])
    %blk0=set_block_theta(%blk0,0)
    %exprs=..
    "1"
    %blk0=set_block_parameters(%blk0,%exprs)
    [scsm0,%l] = add_block(scsm0,%blk0)
    %blk0=instantiate_block("GENSIN_f")
    %blk0=set_block_bkgcolor(%blk0,8)
    %blk0=set_block_flip(%blk0,%t)
    %blk0=set_block_ident(%blk0,'")
    %blk0=set_block_orig(%blk0,[149.63733,208.41067])
    %blk0=set_block_sz(%blk0,[60,40])
    %blk0=set_block_theta(%blk0,0)
    %exprs=..
    ["[22.5, 25]";"[1.714, 1]";"[%pi, 0]"]
    %blk0=set_block_parameters(%blk0,%exprs)
    [scsm0,%l] = add_block(scsm0,%blk0)
    %blk0=instantiate_block("SUMMATION")
    %blk0=set_block_bkgcolor(%blk0,8)
    %blk0=set_block_flip(%blk0,%t)
    %blk0=set_block_ident(%blk0,'")
    %blk0=set_block_orig(%blk0,[288.97067,188.41067])
    %blk0=set_block_sz(%blk0,[40,60])
    %blk0=set_block_theta(%blk0,0)
    %exprs=..
    ["1";"[1;1]";"0"]
    %blk0=set_block_parameters(%blk0,%exprs)
    [scsm0,%l] = add_block(scsm0,%blk0)
    %blk0=instantiate_block("CONST_m")
    %blk0=set_block_bkgcolor(%blk0,8)
    %blk0=set_block_flip(%blk0,%t)
    %blk0=set_block_ident(%blk0,'")
    %blk0=set_block_orig(%blk0,[197.304,147.344])
    %blk0=set_block_sz(%blk0,[40,40])
    %blk0=set_block_theta(%blk0,0)
    %exprs=..
    "[22.5, 45]"
    %blk0=set_block_parameters(%blk0,%exprs)
    [scsm0,%l] = add_block(scsm0,%blk0)
    scsm0 = add_explicit_link(scsm0,[4,1],[3,2],[])
    scsm0 = add_explicit_link(scsm0,[2,1],[3,1],[])
    scsm0 = add_explicit_link(scsm0,[3,1],[1,1],[])
    %blk=fill_superblock(%blk,scsm0)
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,0)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,"Wavy\nSource")
    %blk=set_block_orig(%blk,[130,111])
    %blk=set_block_sz(%blk,[30,30])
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
    %blk=set_block_ident(%blk,"Out1")
    %blk=set_block_orig(%blk,[460,119])
    %blk=set_block_sz(%blk,[30,14])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    scs_m = add_explicit_link(scs_m,[2,1],[5,1],[])
    scs_m = add_explicit_link(scs_m,[4,1],[1,1],[])
    scs_m = add_explicit_link(scs_m,[1,1],[2,1],[])
    scs_m = add_explicit_link(scs_m,[1,2],[2,2],[])
    %blk=instantiate_block("TEXT_f")
    %exprs=..
    ["- Run the model\n- Use the ""Rotate 3-D"" button on the figure toolbar \n  to grab, rotate, and view the surface\n- Change interpolation/extrapolation in the Model Explorer\n- Re-run the model to see the effects";
    "2";
    "5"]
    %blk=set_block_parameters(%blk,%exprs)
    %blk=set_block_orig(%blk,[-299,178])
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("TEXT_f")
    %exprs=..
    ["Look-Up Table algorithm selection demo";"2";"7"]
    %blk=set_block_parameters(%blk,%exprs)
    %blk=set_block_orig(%blk,[-37,305])
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("TEXT_f")
    %exprs=..
    ["Copyright 1990-2007 The MathWorks, Inc.";"2";"3"]
    %blk=set_block_parameters(%blk,%exprs)
    %blk=set_block_orig(%blk,[106,24])
    [scs_m,%l] = add_block(scs_m,%blk)
endfunction
   
scsm1=%subsystem_0();
scsm1 = set_final_time(scsm1,22);
scsm1 = set_solver_parameters(scsm1,["auto";"1e-3";"auto";"22";"0";"1";"auto"]);
%workSpace=..
["_final_simulation_time=22;";
" ";
"// Display mode";
"mode(0);";
" ";
"// Display warning for floating point exception";
"ieee(1);";
" ";
"// !! L.1: Matlab toolbox(es) function get_param not converted, original calling sequence used";
"mh = get_param(""sldemo_tableplot"",""object"");";
"// !! L.2: Matlab toolbox(es) function get_param not converted, original calling sequence used";
"luth = get_param(""sldemo_tableplot/Look-Up Table (n-D)"",""object"");";
"// !! L.3: Unknown function hda not converted, original calling sequence used";
"hda(.view(mh));";
"// !! L.4: Unknown function hda not converted, original calling sequence used";
"hda(.view(luth));";
" ";
"// Display mode";
"mode(0);";
" ";
"// Display warning for floating point exception";
"ieee(1);";
" ";
"loadmatfile(""sldemo_tableplot_data"");";
"// !! L.2: Matlab function figure not yet converted";
"tabfig = mtlb(figure);";
"// ! L.3: mtlb(daexplr) can be replaced by daexplr() or daexplr whether daexplr is an M-file or not";
"hda = mtlb(daexplr);";
"// !! L.4: Matlab function set not yet converted, original calling sequence used";
"// L.4: Name conflict: function name changed from set to %set";
"%set(hda,""position"",[6,458,1077,544]);";
"// !! L.5: Matlab function set not yet converted, original calling sequence used";
"// L.5: Name conflict: function name changed from set to %set";
"%set(tabfig,""Position"",[550,415,674,510]);"]
scsm1=set_model_workspace(scsm1,%workSpace);
scs_m=evaluate_model(scsm1,%scicos_context);
