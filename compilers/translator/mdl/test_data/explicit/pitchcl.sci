function scs_m=%subsystem_1()
    scs_m=instantiate_diagram()
    scs_m=set_diag_bkgcolor(scs_m,8)
    scs_m = set_diag_3D(scs_m,1)
    scs_m = set_diagram_location(scs_m,[203,331,659,531],1)
    scs_m = set_diagram_name(scs_m,"Plane Pitch\nModel")
    %blk=instantiate_block("IN_f")
    %exprs=["1","-1","-1"]
    %blk=set_block_parameters(%blk,%exprs)
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,0)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,"deltac")
    %blk=set_block_orig(%blk,[15,145])
    %blk=set_block_sz(%blk,[20,20])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("GAINBLK")
    %exprs=["K";"0"]
    %blk=set_block_parameters(%blk,%exprs)
    %context=...
        []
    scsm1=instantiate_diagram()
    scsm1 = set_diagram_name(scsm1,"A")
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
    %blk.graphics.gr_i(1)=" "
    %blk=set_block_orig(%blk,[200,200])
    %blk=set_block_sz(%blk,[30,30])
    [scsm1,%l] = add_block(scsm1,%blk)
    scsm1 = add_explicit_link(scsm1,[1,1],[3,1])
    scsm1 = add_explicit_link(scsm1,[3,1],[2,1])
    %blk=instantiate_block("SUPER_f")
    %blk=fill_superblock(%blk,scsm1)
    %context=..
    [" ";
    "// Display mode";
    "mode(0);";
    " ";
    "// Display warning for floating point exception";
    "ieee(1);";
    " ";
    "// ! L.1: mtlb(Mask_1) can be replaced by Mask_1() or Mask_1 whether Mask_1 is an M-file or not";
    "K = mtlb(Mask_1);"]
    %blk = set_superblock_context(%blk,%context)
    %params_values="A"
    %param_num="Mask_1"
    %param_prompts="Gain matrix:"
    %ptitle="Matrix Gain."
    %blk=create_mask(%blk,%params_values,%param_num,%param_prompts,%ptitle)
    %blk.graphics.gr_i(1)=" "
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%f)
    %blk=set_block_ident(%blk,"A")
    %blk=set_block_orig(%blk,[225,80])
    %blk=set_block_sz(%blk,[30,30])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("GAINBLK")
    %exprs=["K";"0"]
    %blk=set_block_parameters(%blk,%exprs)
    %context=...
        []
    scsm1=instantiate_diagram()
    scsm1 = set_diagram_name(scsm1,"B")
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
    %blk.graphics.gr_i(1)=" "
    %blk=set_block_orig(%blk,[200,200])
    %blk=set_block_sz(%blk,[30,30])
    [scsm1,%l] = add_block(scsm1,%blk)
    scsm1 = add_explicit_link(scsm1,[1,1],[3,1])
    scsm1 = add_explicit_link(scsm1,[3,1],[2,1])
    %blk=instantiate_block("SUPER_f")
    %blk=fill_superblock(%blk,scsm1)
    %context=..
    [" ";
    "// Display mode";
    "mode(0);";
    " ";
    "// Display warning for floating point exception";
    "ieee(1);";
    " ";
    "// ! L.1: mtlb(Mask_1) can be replaced by Mask_1() or Mask_1 whether Mask_1 is an M-file or not";
    "K = mtlb(Mask_1);"]
    %blk = set_superblock_context(%blk,%context)
    %params_values="B"
    %param_num="Mask_1"
    %param_prompts="Gain matrix:"
    %ptitle="Matrix Gain."
    %blk=create_mask(%blk,%params_values,%param_num,%param_prompts,%ptitle)
    %blk.graphics.gr_i(1)=" "
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,"B")
    %blk=set_block_orig(%blk,[90,140])
    %blk=set_block_sz(%blk,[30,30])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("GAINBLK")
    %exprs=["K";"0"]
    %blk=set_block_parameters(%blk,%exprs)
    %context=...
        []
    scsm1=instantiate_diagram()
    scsm1 = set_diagram_name(scsm1,"C")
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
    %blk.graphics.gr_i(1)=" "
    %blk=set_block_orig(%blk,[200,200])
    %blk=set_block_sz(%blk,[30,30])
    [scsm1,%l] = add_block(scsm1,%blk)
    scsm1 = add_explicit_link(scsm1,[1,1],[3,1])
    scsm1 = add_explicit_link(scsm1,[3,1],[2,1])
    %blk=instantiate_block("SUPER_f")
    %blk=fill_superblock(%blk,scsm1)
    %context=..
    [" ";
    "// Display mode";
    "mode(0);";
    " ";
    "// Display warning for floating point exception";
    "ieee(1);";
    " ";
    "// ! L.1: mtlb(Mask_1) can be replaced by Mask_1() or Mask_1 whether Mask_1 is an M-file or not";
    "K = mtlb(Mask_1);"]
    %blk = set_superblock_context(%blk,%context)
    %params_values="C"
    %param_num="Mask_1"
    %param_prompts="Gain matrix:"
    %ptitle="Matrix Gain."
    %blk=create_mask(%blk,%params_values,%param_num,%param_prompts,%ptitle)
    %blk.graphics.gr_i(1)=" "
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,"C")
    %blk=set_block_orig(%blk,[315,130])
    %blk=set_block_sz(%blk,[30,30])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("GAINBLK")
    %exprs=["K";"0"]
    %blk=set_block_parameters(%blk,%exprs)
    %context=...
        []
    scsm1=instantiate_diagram()
    scsm1 = set_diagram_name(scsm1,"D")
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
    %blk.graphics.gr_i(1)=" "
    %blk=set_block_orig(%blk,[200,200])
    %blk=set_block_sz(%blk,[30,30])
    [scsm1,%l] = add_block(scsm1,%blk)
    scsm1 = add_explicit_link(scsm1,[1,1],[3,1])
    scsm1 = add_explicit_link(scsm1,[3,1],[2,1])
    %blk=instantiate_block("SUPER_f")
    %blk=fill_superblock(%blk,scsm1)
    %context=..
    [" ";
    "// Display mode";
    "mode(0);";
    " ";
    "// Display warning for floating point exception";
    "ieee(1);";
    " ";
    "// ! L.1: mtlb(Mask_1) can be replaced by Mask_1() or Mask_1 whether Mask_1 is an M-file or not";
    "K = mtlb(Mask_1);"]
    %blk = set_superblock_context(%blk,%context)
    %params_values="D"
    %param_num="Mask_1"
    %param_prompts="Gain matrix:"
    %ptitle="Matrix Gain."
    %blk=create_mask(%blk,%params_values,%param_num,%param_prompts,%ptitle)
    %blk.graphics.gr_i(1)=" "
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,"D")
    %blk=set_block_orig(%blk,[315,35])
    %blk=set_block_sz(%blk,[30,30])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("INTEGRAL_m")
    %exprs=["0";"0";"0";"%inf";"-%inf"]
    %blk=set_block_parameters(%blk,%exprs)
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,"Integrator")
    %blk=set_block_orig(%blk,[225,130])
    %blk=set_block_sz(%blk,[30,30])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("SUMMATION")
    %blk=set_block_parameters(%blk,["1";"[1,1]";"0"])
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,2)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,"Sum")
    %blk=set_block_orig(%blk,[160,132])
    %blk=set_block_sz(%blk,[30,31])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("SUMMATION")
    %blk=set_block_parameters(%blk,["1";"[1,1]";"0"])
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,2)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,"Sum1")
    %blk=set_block_orig(%blk,[375,122])
    %blk=set_block_sz(%blk,[30,31])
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
    %blk=set_block_ident(%blk,"theta")
    %blk=set_block_orig(%blk,[425,125])
    %blk=set_block_sz(%blk,[20,20])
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
    %blk=set_block_ident(%blk,"X")
    %blk=set_block_orig(%blk,[425,165])
    %blk=set_block_sz(%blk,[20,20])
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
    scs_m = add_explicit_link(scs_m,[8,1],[9,1],[])
    scs_m = add_explicit_link(scs_m,[1,1],[11,1],[20,0])
    scs_m = add_explicit_link(scs_m,[11,1],[5,1],[0,-105])
    scs_m = add_explicit_link(scs_m,[11,2],[3,1],[])
    scs_m = add_explicit_link(scs_m,[6,1],[12,1],[15,0])
    scs_m = add_explicit_link(scs_m,[12,1],[2,1],[0,-50])
    scs_m = add_explicit_link(scs_m,[12,2],[13,1],[15,0])
    scs_m = add_explicit_link(scs_m,[13,1],[10,1],[0,30])
    scs_m = add_explicit_link(scs_m,[13,2],[4,1],[])
    scs_m = add_explicit_link(scs_m,[5,1],[8,2],[10,0])
    scs_m = add_explicit_link(scs_m,[4,1],[8,1],[])
    scs_m = add_explicit_link(scs_m,[3,1],[7,1],[])
    scs_m = add_explicit_link(scs_m,[2,1],[7,2],[-80,0;0,45])
    scs_m = add_explicit_link(scs_m,[7,1],[6,1],[])
    %blk=instantiate_block("TEXT_f")
    %exprs=..
    ["X";"2";"3"]
    %blk=set_block_parameters(%blk,%exprs)
    %blk=set_block_orig(%blk,[273,153])
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("TEXT_f")
    %exprs=..
    ["d/dt(X)";"2";"3"]
    %blk=set_block_parameters(%blk,%exprs)
    %blk=set_block_orig(%blk,[175,153])
    [scs_m,%l] = add_block(scs_m,%blk)
endfunction
   
function scs_m=%subsystem_0()
    scs_m=instantiate_diagram()
    scs_m=set_diag_bkgcolor(scs_m,8)
    scs_m = set_diag_3D(scs_m,1)
    scs_m = set_diagram_location(scs_m,[403,128,760,289],1)
    scs_m = set_diagram_name(scs_m,"pitchcl")
    %blk=instantiate_block("GAINBLK")
    %exprs=["K";"0"]
    %blk=set_block_parameters(%blk,%exprs)
    %context=...
        []
    scsm1=instantiate_diagram()
    scsm1 = set_diagram_name(scsm1,"K")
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
    %blk.graphics.gr_i(1)=" "
    %blk=set_block_orig(%blk,[200,200])
    %blk=set_block_sz(%blk,[30,30])
    [scsm1,%l] = add_block(scsm1,%blk)
    scsm1 = add_explicit_link(scsm1,[1,1],[3,1])
    scsm1 = add_explicit_link(scsm1,[3,1],[2,1])
    %blk=instantiate_block("SUPER_f")
    %blk=fill_superblock(%blk,scsm1)
    %context=..
    [" ";
    "// Display mode";
    "mode(0);";
    " ";
    "// Display warning for floating point exception";
    "ieee(1);";
    " ";
    "// ! L.1: mtlb(Mask_1) can be replaced by Mask_1() or Mask_1 whether Mask_1 is an M-file or not";
    "K = mtlb(Mask_1);"]
    %blk = set_superblock_context(%blk,%context)
    %params_values="K"
    %param_num="Mask_1"
    %param_prompts="Gain matrix:"
    %ptitle="Matrix Gain."
    %blk=create_mask(%blk,%params_values,%param_num,%param_prompts,%ptitle)
    %blk.graphics.gr_i(1)=" "
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%f)
    %blk=set_block_ident(%blk,"K")
    %blk=set_block_orig(%blk,[210,21])
    %blk=set_block_sz(%blk,[30,30])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("SUPER_f")
    %blk.graphics.gr_i(1)=" "
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,2)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,"Plane Pitch\nModel")
    %blk=set_block_orig(%blk,[195,86])
    %blk=set_block_sz(%blk,[60,60])
    %blk=set_block_theta(%blk,0)
    %blk=fill_superblock(%blk,%subsystem_1())
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("CSCOPE")
    %exprs=["1 3 5 7 9 11 13 15";"-1";"[188,365]";"[324,239]";"[-5]";"[5]";"_final_simulation_time";"20";"1";"Scope"]
    %blk=set_block_parameters(%blk,%exprs)
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,0)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,"Scope")
    %blk=set_block_orig(%blk,[310,116])
    %blk=set_block_sz(%blk,[30,30])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("STEP_FUNC")
    %exprs=["0";"0";"1"]
    %blk=set_block_parameters(%blk,%exprs)
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_nin(%blk,0)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,"Step")
    %blk=set_block_orig(%blk,[20,111])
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
    %blk=set_block_ident(%blk,"Sum")
    %blk=set_block_orig(%blk,[110,103])
    %blk=set_block_sz(%blk,[30,31])
    %blk=set_block_theta(%blk,0)
    [scs_m,%l] = add_block(scs_m,%blk)
    scs_m = add_explicit_link(scs_m,[5,1],[2,1],[])
    scs_m = add_explicit_link(scs_m,[1,1],[5,2],[-110,0])
    scs_m = add_explicit_link(scs_m,[4,1],[5,1],[])
    scs_m = add_explicit_link(scs_m,[2,2],[1,1],[0,-65])
    scs_m = add_explicit_link(scs_m,[2,1],[3,1],[])
endfunction
   
scsm1=%subsystem_0();
scsm1 = set_final_time(scsm1,10);
scsm1 = set_solver_parameters(scsm1,["1e-6";"1e-3";"auto";"10";"0";"1";"auto"]);
%workSpace=..
"_final_simulation_time=10;"
scsm1=set_model_workspace(scsm1,%workSpace);
scs_m=evaluate_model(scsm1,%scicos_context);
