function scs_m=%subsystem_3()
    scs_m=instantiate_diagram()
    scs_m=set_diag_bkgcolor(scs_m,8)
    scs_m = set_diag_3D(scs_m,list(%t,33))
    scs_m = set_model_name(scs_m,"foo")
    scs_m = set_solver_parameters(scs_m,[0;0;0;0;0;0])
    scs_m = set_final_time(scs_m,100000)
    %context=..
    " "
    scs_m = set_diagram_context(scs_m,%context)
    %blk=instantiate_block("TEXT_f")
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("CLKOUT_f")
    %blk=set_block_evtnin(%blk,1)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_nin(%blk,0)
    %blk=set_block_nout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,'")
    %blk=set_block_orig(%blk,[399,162])
    %blk=set_block_sz(%blk,[20,20])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    "1"
    %blk=set_block_parameters(%blk,%exprs)
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,2) then pause,end
    %blk=instantiate_block("EVTDLY_f")
    %blk=set_block_evtnin(%blk,1)
    %blk=set_block_evtnout(%blk,1)
    %blk=set_block_nin(%blk,0)
    %blk=set_block_nout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,'")
    %blk=set_block_orig(%blk,[320,232])
    %blk=set_block_sz(%blk,[40,40])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    ["0.03";"0"]
    %blk=set_block_parameters(%blk,%exprs)
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,3) then pause,end
    %blk=instantiate_block("TEXT_f")
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("CLKSPLIT_f")
    %blk=set_block_evtnin(%blk,1)
    %blk=set_block_evtnout(%blk,2)
    %blk=set_block_nin(%blk,0)
    %blk=set_block_nout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,'")
    %blk=set_block_orig(%blk,[380.71066;172])
    %blk=set_block_sz(%blk,[1,1])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    " "
    %blk=set_block_parameters(%blk,%exprs)
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,5) then pause,end
    scs_m = add_explicit_link(scs_m,[5,1,0],[2,1,1],[])
    scs_m = add_explicit_link(scs_m,[5,2,0],[3,1,1],[])
    scs_m = add_explicit_link(scs_m,[3,1,0],[5,1,1],[])
endfunction
   
function scs_m=%subsystem_2()
    scs_m=instantiate_diagram()
    scs_m=set_diag_bkgcolor(scs_m,8)
    scs_m = set_diag_3D(scs_m,list(%t,33))
    scs_m = set_model_name(scs_m,"Observer")
    scs_m = set_solver_parameters(scs_m,[0;0;0;0;0;0])
    scs_m = set_final_time(scs_m,100000)
    %context=..
    " "
    scs_m = set_diagram_context(scs_m,%context)
    %blk=instantiate_block("CLSS_f")
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,'")
    %blk=set_block_orig(%blk,[210.15228,213.03797])
    %blk=set_block_sz(%blk,[60,40])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    ["A-K*C";"[B,K]";"eye(A)";"zeros([B,K])";"zeros(x0)"]
    %blk=set_block_parameters(%blk,%exprs)
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,1) then pause,end
    %blk=instantiate_block("MUX_f")
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_nin(%blk,2)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,'")
    %blk=set_block_orig(%blk,[117.7665,213.03797])
    %blk=set_block_sz(%blk,[40,40])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    "2"
    %blk=set_block_parameters(%blk,%exprs)
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,2) then pause,end
    %blk=instantiate_block("IN_f")
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_nin(%blk,0)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,'")
    %blk=set_block_orig(%blk,[32.48731,229.70464])
    %blk=set_block_sz(%blk,[20,20])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    ["1";"-1";"-1"]
    %blk=set_block_parameters(%blk,%exprs)
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,3) then pause,end
    %blk=instantiate_block("OUT_f")
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,'")
    %blk=set_block_orig(%blk,[382.74112,223.03797])
    %blk=set_block_sz(%blk,[20,20])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    "1"
    %blk=set_block_parameters(%blk,%exprs)
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,4) then pause,end
    %blk=instantiate_block("IN_f")
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_nin(%blk,0)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,'")
    %blk=set_block_orig(%blk,[31.472081,206.20253])
    %blk=set_block_sz(%blk,[20,20])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    ["2";"-1";"-1"]
    %blk=set_block_parameters(%blk,%exprs)
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,5) then pause,end
    scs_m = add_explicit_link(scs_m,[3,1,0],[2,1,1],[])
    scs_m = add_explicit_link(scs_m,[2,1,0],[1,1,1],[])
    scs_m = add_explicit_link(scs_m,[1,1,0],[4,1,1],[])
    scs_m = add_explicit_link(scs_m,[5,1,0],[2,2,1],[])
endfunction
   
function scs_m=%subsystem_1()
    scs_m=instantiate_diagram()
    scs_m=set_diag_bkgcolor(scs_m,8)
    scs_m = set_diag_3D(scs_m,list(%t,33))
    scs_m = set_model_name(scs_m,"System")
    scs_m = set_solver_parameters(scs_m,[0;0;0;0;0;0])
    scs_m = set_final_time(scs_m,100000)
    %context=..
    " "
    scs_m = set_diagram_context(scs_m,%context)
    %blk=instantiate_block("CLSS_f")
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,'")
    %blk=set_block_orig(%blk,[111.67513,242.65823])
    %blk=set_block_sz(%blk,[60,40])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    ["A";"B";"eye(A)";"zeros(B)";"x0"]
    %blk=set_block_parameters(%blk,%exprs)
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,1) then pause,end
    %blk=instantiate_block("GAIN_f")
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,'")
    %blk=set_block_orig(%blk,[272.08122,242.65823])
    %blk=set_block_sz(%blk,[40,40])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    "C"
    %blk=set_block_parameters(%blk,%exprs)
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,2) then pause,end
    %blk=instantiate_block("OUT_f")
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,'")
    %blk=set_block_orig(%blk,[356.34518,252.65823])
    %blk=set_block_sz(%blk,[20,20])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    "1"
    %blk=set_block_parameters(%blk,%exprs)
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,3) then pause,end
    %blk=instantiate_block("OUT_f")
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,'")
    %blk=set_block_orig(%blk,[358.37563,165.18987])
    %blk=set_block_sz(%blk,[20,20])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    "2"
    %blk=set_block_parameters(%blk,%exprs)
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,4) then pause,end
    %blk=instantiate_block("IN_f")
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_nin(%blk,0)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,'")
    %blk=set_block_orig(%blk,[30.456853,252.65823])
    %blk=set_block_sz(%blk,[20,20])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    ["1";"-1";"-1"]
    %blk=set_block_parameters(%blk,%exprs)
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,5) then pause,end
    scs_m = add_explicit_link(scs_m,[5,1,0],[1,1,1],[])
    %blk=instantiate_block("TEXT_f")
    [scs_m,%l] = add_block(scs_m,%blk)
    scs_m = add_explicit_link(scs_m,[2,1,0],[3,1,1],[])
    %blk=instantiate_block("SPLIT_f")
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,2)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,'")
    %blk=set_block_orig(%blk,[211.02761;262.65823])
    %blk=set_block_sz(%blk,[0.3333333,0.3333333])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    []
    %blk=set_block_parameters(%blk,%exprs)
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,9) then pause,end
    scs_m = add_explicit_link(scs_m,[9,1,0],[2,1,1],[])
    scs_m = add_explicit_link(scs_m,[9,2,0],[4,1,1],[])
    scs_m = add_explicit_link(scs_m,[1,1,0],[9,1,1],[])
endfunction
   
function scs_m=%subsystem_0()
    scs_m=instantiate_diagram()
    scs_m=set_diag_bkgcolor(scs_m,8)
    scs_m = set_diag_3D(scs_m,list(%t,33))
    scs_m = set_diagram_location(scs_m,[322,118,1043,618],1.4)
    scs_m = set_model_name(scs_m,["Controller","C:/Program Files/scicoslab44b8/demos/scicos/"])
    scs_m = set_solver_parameters(scs_m,[0.0001;0.000001;1.000D-10;100001;0;0])
    scs_m = set_final_time(scs_m,29)
    %context=..
    ["A=[-.3,3,1;0,0,2;0,0,0];B=[1;2;3];C=[1,1,2;0,2,3];D=0;x0=[-2;1;2]";
    "K=ppol(A'',C'',-.7*ones(x0))'';";
    "L=-ppol(A,B,-.7*ones(x0));";
    "";
    ""]
    scs_m = set_diagram_context(scs_m,%context)
    %blk=instantiate_block("SUPER_f")
    %blk=set_block_bkgcolor(%blk,15)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,2)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,'")
    %blk=set_block_orig(%blk,[164.46701,304.17722])
    %blk=set_block_sz(%blk,[40,40])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    []
    %blk=set_block_parameters(%blk,%exprs)
    %blk=fill_superblock(%blk,%subsystem_1())
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,1) then pause,end
    %blk=instantiate_block("DSUPER")
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_nin(%blk,2)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,'")
    %blk=set_block_orig(%blk,[313.70558,317.51055])
    %blk=set_block_sz(%blk,[40,40])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    list(["K";"C";"B";"A";"x0"],..
    list(["K";"C";"B";"A";"x0"],["Set block parameters";"K";"C";"B";"A";"x0"],..
    list("pol",-1,"pol",-1,"pol",-1,"pol",-1,"pol",-1)))
    %blk=set_block_parameters(%blk,%exprs)
    %blk=fill_superblock(%blk,%subsystem_2())
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,2) then pause,end
    %blk=instantiate_block("CSCOPE")
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,'")
    %blk=set_block_orig(%blk,[479.18782,258.77637])
    %blk=set_block_sz(%blk,[40,40])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    ["1 3 5 7 9 11 13 15";"-1";"[]";"[600;400]";"-3";"3";"30";"20";"1";""]
    %blk=set_block_parameters(%blk,%exprs)
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,3) then pause,end
    %blk=instantiate_block("CLOCK_f")
    %blk=set_block_bkgcolor(%blk,[])
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,1)
    %blk=set_block_nin(%blk,0)
    %blk=set_block_nout(%blk,0)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,'")
    %blk=set_block_orig(%blk,[479.18782,360])
    %blk=set_block_sz(%blk,[40,40])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    []
    %blk=set_block_parameters(%blk,%exprs)
    %blk=fill_superblock(%blk,%subsystem_3())
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,4) then pause,end
    %blk=instantiate_block("TEXT_f")
    %blk=set_block_orig(%blk,[158.37563,360])
    %blk=set_block_sz(%blk,[26.405299,11.017818])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    ["System";"2";"2"]
    %blk=set_block_parameters(%blk,%exprs)
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,5) then pause,end
    %blk=instantiate_block("TEXT_f")
    %blk=set_block_orig(%blk,[221.3198,334.93671])
    %blk=set_block_sz(%blk,[3.6674026,8.8142547])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    ["y";"2";"1"]
    %blk=set_block_parameters(%blk,%exprs)
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,6) then pause,end
    %blk=instantiate_block("TEXT_f")
    %blk=set_block_orig(%blk,[218.27411,297.34177])
    %blk=set_block_sz(%blk,[3.6674026,8.8142547])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    ["x";"2";"1"]
    %blk=set_block_parameters(%blk,%exprs)
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,7) then pause,end
    %blk=instantiate_block("TEXT_f")
    %blk=set_block_orig(%blk,[98.477157,305.31646])
    %blk=set_block_sz(%blk,[3.6674026,8.8142547])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    ["u";"2";"1"]
    %blk=set_block_parameters(%blk,%exprs)
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,8) then pause,end
    %blk=instantiate_block("TEXT_f")
    %blk=set_block_orig(%blk,[375.63452,340.63291])
    %blk=set_block_sz(%blk,[16.136571,8.8142547])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    ["est. x";"2";"1"]
    %blk=set_block_parameters(%blk,%exprs)
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,9) then pause,end
    %blk=instantiate_block("TEXT_f")
    %blk=set_block_orig(%blk,[457.12503,262.5626])
    %blk=set_block_sz(%blk,[13.202649,8.8142547])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    ["error";"2";"1"]
    %blk=set_block_parameters(%blk,%exprs)
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,10) then pause,end
    %blk=instantiate_block("RAND_f")
    %blk=set_block_bkgcolor(%blk,31)
    %blk=set_block_evtnin(%blk,1)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_nin(%blk,0)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,'")
    %blk=set_block_orig(%blk,[25.279188,201.07595])
    %blk=set_block_sz(%blk,[60,40])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    ["1";
    "zeros(size(B,''c'')+size(C,''r''),1)";
    "[0.1*ones(size(B,''c''),1);0.1*ones(size(C,''r''),1)]";
    "0"]
    %blk=set_block_parameters(%blk,%exprs)
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,11) then pause,end
    %blk=instantiate_block("SUM_f")
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_nin(%blk,3)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,'")
    %blk=set_block_orig(%blk,[249.64467,322.51055])
    %blk=set_block_sz(%blk,[16.666667,16.666667])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    "[1;1;1]"
    %blk=set_block_parameters(%blk,%exprs)
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,12) then pause,end
    scs_m = add_explicit_link(scs_m,[1,1,0],[12,2,1],[])
    scs_m = add_explicit_link(scs_m,[12,1,0],[2,2,1],[])
    %blk=instantiate_block("SUM_f")
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_nin(%blk,3)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,'")
    %blk=set_block_orig(%blk,[116.64975,315.84388])
    %blk=set_block_sz(%blk,[16.666667,16.666667])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    "[1;1;1]"
    %blk=set_block_parameters(%blk,%exprs)
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,15) then pause,end
    %blk=instantiate_block("GAINBLK")
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_flip(%blk,%f)
    %blk=set_block_ident(%blk,'")
    %blk=set_block_orig(%blk,[172.48731,436.89873])
    %blk=set_block_sz(%blk,[40,40])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    ["L";"0"]
    %blk=set_block_parameters(%blk,%exprs)
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,16) then pause,end
    %blk=instantiate_block("TEXT_f")
    %blk=set_block_orig(%blk,[305.48223,368.5443])
    %blk=set_block_sz(%blk,[32.273143,11.017818])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    ["Observer";"2";"2"]
    %blk=set_block_parameters(%blk,%exprs)
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,17) then pause,end
    %blk=instantiate_block("TEXT_f")
    [scs_m,%l] = add_block(scs_m,%blk)
    %blk=instantiate_block("TEXT_f")
    %blk=set_block_orig(%blk,[83.857868,469.59493])
    %blk=set_block_sz(%blk,[49.143195,11.017818])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    ["Feedback gain";"2";"2"]
    %blk=set_block_parameters(%blk,%exprs)
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,19) then pause,end
    %blk=instantiate_block("SPLIT_f")
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,2)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,'")
    %blk=set_block_orig(%blk,[103.45178;395.88607])
    %blk=set_block_sz(%blk,[0.3333333,0.3333333])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    []
    %blk=set_block_parameters(%blk,%exprs)
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,20) then pause,end
    scs_m = add_explicit_link(scs_m,[20,1,0],[15,2,1],[])
    scs_m = add_explicit_link(scs_m,[20,2,0],[2,1,1],[])
    %blk=instantiate_block("TEXT_f")
    [scs_m,%l] = add_block(scs_m,%blk)
    scs_m = add_explicit_link(scs_m,[15,1,0],[1,1,1],[])
    %blk=instantiate_block("SUMMATION")
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_nin(%blk,2)
    %blk=set_block_nout(%blk,1)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,'")
    %blk=set_block_orig(%blk,[430.4473,263.77637])
    %blk=set_block_sz(%blk,[20;30])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    ["1";"[-1;1]";"0"]
    %blk=set_block_parameters(%blk,%exprs)
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,25) then pause,end
    scs_m = add_explicit_link(scs_m,[25,1,0],[3,1,1],[])
    scs_m = add_explicit_link(scs_m,[1,2,0],[25,2,1],[])
    %blk=instantiate_block("SPLIT_f")
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,2)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,'")
    %blk=set_block_orig(%blk,[409.69795;337.51055])
    %blk=set_block_sz(%blk,[0.3333333,0.3333333])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    []
    %blk=set_block_parameters(%blk,%exprs)
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,28) then pause,end
    scs_m = add_explicit_link(scs_m,[28,1,0],[16,1,1],[])
    scs_m = add_explicit_link(scs_m,[28,2,0],[25,1,1],[])
    scs_m = add_explicit_link(scs_m,[4,1,0],[11,1,1],[])
    %blk=instantiate_block("DEMUX")
    %blk=set_block_bkgcolor(%blk,8)
    %blk=set_block_evtnin(%blk,0)
    %blk=set_block_evtnout(%blk,0)
    %blk=set_block_nin(%blk,1)
    %blk=set_block_nout(%blk,2)
    %blk=set_block_flip(%blk,%t)
    %blk=set_block_ident(%blk,'")
    %blk=set_block_orig(%blk,[148.84898,201.07595])
    %blk=set_block_sz(%blk,[10,40])
    %blk=set_block_theta(%blk,0)
    %exprs=..
    "2"
    %blk=set_block_parameters(%blk,%exprs)
    [scs_m,%l] = add_block(scs_m,%blk)
    if ~isequal(%l,32) then pause,end
    scs_m = add_explicit_link(scs_m,[11,1,0],[32,1,1],[])
    scs_m = add_explicit_link(scs_m,[32,1,0],[15,1,1],[])
    scs_m = add_explicit_link(scs_m,[32,2,0],[12,1,1],[])
    scs_m = add_explicit_link(scs_m,[16,1,0],[20,1,1],[])
    scs_m = add_explicit_link(scs_m,[2,1,0],[28,1,1],[])
endfunction
   
if ~exists("%scicos_context") then %scicos_context=struct();end
scs_m=evaluate_model(%subsystem_0(),%scicos_context);
