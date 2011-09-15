function fname = codegen(scs_m)
    scs_m=cleanup(scs_m)
    scs_m=do_purge(scs_m)
    txt=create_sub(scs_m)
    txt($+1)="if ~exists('"%scicos_context'") then %scicos_context=struct();end"
    txt($+1)="scs_m=evaluate_model(%subsystem_0(),%scicos_context);"
    fname=TMPDIR+"/"+scs_m.props.title(1)
    fname=strsubst(fname,'/','\')
    host("del "+fname+".sci")
    write(fname+".sci",txt,'(a)')
endfunction

function scs_m=cleanup(scs_m)
// in scs_m a block may come after a link connecting it
// we place such links at the end
  norig=lstsize(scs_m.objs)
  for i=1:norig
    o=scs_m.objs(i)
    if typeof(o)=='Link' then
      if o.from(1)>i | o.to(1)>i then
        n=lstsize(scs_m.objs)
        scs_m.objs(n+1)=o  //link info inside the blocks is now 
        scs_m.objs(i)=mlist('Deleted')
        if o.ct(2)>0 then
           scs_m.objs(o.from(1)).graphics.pout(o.from(2))=n+1
           scs_m.objs(o.to(1)).graphics.pin(o.to(2))=n+1
        else
           scs_m.objs(o.from(1)).graphics.peout(o.from(2))=n+1
           scs_m.objs(o.to(1)).graphics.pein(o.to(2))=n+1
        end
      end
    elseif typeof(o)=='Block' &(o.model.sim=='super'| o.model.sim=='csuper'| o.model.sim(1)=='asuper') then
       scs_m.objs(i).model.rpar=cleanup(o.model.rpar)
    end
  end
endfunction

function [txt,inde]=create_sub(scs_m)
  global %ind
  %ind=%ind+1
  inde=%ind
  ID="    "  // Indentation
  txt="function scs_m=%subsystem_"+string(%ind)+"()"
  txt($+1)=ID+"scs_m=instantiate_diagram()"
  txt($+1)=ID+"scs_m=set_diag_bkgcolor(scs_m,"+string(scs_m.props.options.Background(1))+")"
  txt($+1)=ID+"scs_m = set_diag_3D(scs_m,"+sci2exp(scs_m.props.options("3D"))+")"
  if size(scs_m.props.wpar,"*")>12 then
    %zoom=scs_m.props.wpar(13)
    sz=scs_m.props.wpar(9:10)
    pos=scs_m.props.wpar(11:12)
    loc = [pos,sz+pos]
    txt($+1)=ID+"scs_m = set_diagram_location(scs_m,"+sci2exp(loc)+","+string(%zoom)+")"
  end
  txt($+1)=ID+"scs_m = set_model_name(scs_m,"+sci2exp(scs_m.props.title)+")"
  txt($+1)=ID+"scs_m = set_solver_parameters(scs_m,"+sci2exp(scs_m.props.tol)+")"
  txt($+1)=ID+"scs_m = set_final_time(scs_m,"+string(scs_m.props.tf)+")"
  txt($+1)=ID+"%context=.."
  txt=[txt;ID+sci2exp(scs_m.props.context)]
  txt($+1)=ID+"scs_m = set_diagram_context(scs_m,%context)"
  for k=1:lstsize(scs_m.objs)
    o=scs_m.objs(k)
    if typeof(o)=='Block' then
       txt($+1)=ID+"%blk=instantiate_block('""+o.gui+"'")"
       if type(o.graphics.gr_i)==15 then
         txt($+1)=ID+"%blk=set_block_bkgcolor(%blk,"+sci2exp(o.graphics.gr_i(2))+")"
       end
       txt($+1)=ID+"%blk=set_block_evtnin(%blk,"+string(size(o.graphics.pein,"*"))+")"
       txt($+1)=ID+"%blk=set_block_evtnout(%blk,"+string(size(o.graphics.peout,"*"))+")"
       if ~isempty(find(o.graphics.in_implicit=="I")) then
         txt($+1)=ID+"%blk=set_block_nin(%blk,"+string(size(o.graphics.pin,"*"))+..
           ","+sci2exp(o.graphics.in_implicit)+")"
       else       
         txt($+1)=ID+"%blk=set_block_nin(%blk,"+string(size(o.graphics.pin,"*"))+")"
       end
       if ~isempty(find(o.graphics.out_implicit=="I")) then
         txt($+1)=ID+"%blk=set_block_nout(%blk,"+string(size(o.graphics.pout,"*"))+..
           ","+sci2exp(o.graphics.out_implicit)+")"
       else
         txt($+1)=ID+"%blk=set_block_nout(%blk,"+string(size(o.graphics.pout,"*"))+")"
       end
       txt($+1)=ID+"%blk=set_block_flip(%blk,"+sci2exp(o.graphics.flip)+")"
       txt($+1)=ID+"%blk=set_block_ident(%blk,"'"+o.graphics.id+"'")"
       txt($+1)=ID+"%blk=set_block_orig(%blk,"+sci2exp(o.graphics.orig)+")"
       txt($+1)=ID+"%blk=set_block_sz(%blk,"+sci2exp(o.graphics.sz)+")"
       txt($+1)=ID+"%blk=set_block_theta(%blk,"+sci2exp(o.graphics.theta)+")"
       txt($+1)=ID+"%exprs=.."
       txt=[txt;ID+sci2exp(o.graphics.exprs)]
       txt($+1)=ID+"%blk=set_block_parameters(%blk,%exprs)"

       if o.model.sim=='super'| o.model.sim=='csuper'| o.model.sim(1)=='asuper' then
         [txt1,inde1]=create_sub(o.model.rpar)
         txt=[txt1;txt]
         txt($+1)=ID+"%blk=fill_superblock(%blk,%subsystem_"+string(inde1)+"())"
       end
       txt($+1)=ID+"[scs_m,%l] = add_block(scs_m,%blk)"
       txt($+1)=ID+"if ~isequal(%l,"+string(k)+") then pause,end"     
    elseif typeof(o)=='Link' then
       from=[o.from(1),o.from(2)]
       to=[o.to(1),o.to(2)]
       if o.ct(2)==1 | o.ct(2)==3 then
          txt($+1)=ID+"scs_m = add_explicit_link(scs_m,"+sci2exp(from)+","+sci2exp(to)+",[])"
       elseif o.ct(2)==-1  then
          txt($+1)=ID+"scs_m = add_event_link(scs_m,"+sci2exp(from)+","+sci2exp(to)+",[])"
       elseif o.ct(2)==2 then
          from(3)=o.from(3)
          to(3)=o.to(3)
          txt($+1)=ID+"scs_m = add_implicit_link(scs_m,"+sci2exp(from)+","+sci2exp(to)+",[])"
       else
          error('unknown link type: '+string(ct(2)))
       end
    elseif typeof(o)=='Text' then
       txt($+1)=ID+"%blk=instantiate_block('""+o.gui+"'")"
       txt($+1)=ID+"%blk=set_block_orig(%blk,"+sci2exp(o.graphics.orig)+")"
       txt($+1)=ID+"%blk=set_block_sz(%blk,"+sci2exp(o.graphics.sz)+")"
       txt($+1)=ID+"%blk=set_block_theta(%blk,"+sci2exp(o.graphics.theta)+")"
       txt($+1)=ID+"%exprs=.."
       txt=[txt;ID+sci2exp(o.graphics.exprs)]
       txt($+1)=ID+"%blk=set_block_parameters(%blk,%exprs)"
       txt($+1)=ID+"[scs_m,%l] = add_block(scs_m,%blk)"
       txt($+1)=ID+"if ~isequal(%l,"+string(k)+") then pause,end"     

    else
       txt($+1)=ID+"%blk=mlist('"Deleted'")"
       txt($+1)=ID+"[scs_m,%l] = add_block(scs_m,%blk)"
    end
  end
  txt($+1)="endfunction"
  txt($+1)="   "
endfunction

function [fnamec,scs_m]=translate(mcos)
    load(mcos)
    load("SCI/macros/scicos/lib")
    exec(loadpallibs, 1)
    options=default_options()
    getd("c:/cygwin/home/ramin/MDL/scilab/")
    global %ind
    %ind=-1
    fname=codegen(scs_m)
    exec(fname+".sci")
    fnamec=fname+".cos"
    [u,err]=mopen(fnamec,'wb')
    save(u,scs_m,list())
    mclose(u)
endfunction
