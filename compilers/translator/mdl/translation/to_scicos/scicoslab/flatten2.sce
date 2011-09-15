function scs_m = add_line(scs_m,line)
  if type(line.src)==15 then
     src=forscicoslab(line.src,scs_m)
  else
     src=line.src
  end  

  points=line.points
  if isfield(line,"branches") then
    branches = line.branches 
    num_branches = size(branches) 

    [%blk,%ind]=instantiate_block("SPLIT_f")
    %blk = set_block_nout(%blk,num_branches)
    %blk = set_block_ident(%blk,"ID_"+string(%ind))

    split_num=get_block_number(scs_m,get_block_ident(%blk))
    scs_m = add_explicit_link(scs_m,src,[split_num 1],points)

    for i=1:num_branches 
       branch = branches(i)  // see branch as a line
       branch.src = [%ind i]  // add the missing source to branch
       scs_m=line_flatten(scs_m,branch)
    end
  elseif isfield(line,"dest") then
    if type(line.src)==15 then
      dest=forscicoslab(line.dest,scs_m)
    else
      dest=line.dest
    end  
    scs_m = add_explicit_link(scs_m,src,dest,points)
    return
  else
     error("A source has no corresponding branch or destination.")
  end
endfunction

function src=forscicoslab(src,scs_m)
  for i=1:lstsize(scs_m)
     if isequal(scs_m.objs(i).graphics.id,src(1)) then
          src=[i,src(2)]
          return
     end
  end
  error('Can not find block "+src(1))
endfunction

function sp=get_new_split()
  global i
  sp="split"+string(i)
  i=i+1
endfunction

function p=new_port(Block,Port)
  p=list(Block,Port)
endfunction

function main(Line)
  res = line_flatten(Line,list())
  for l=res
     if type(l)==17 then
       disp("Line {")
       disp("   SrcBlock     "+l.src(1))
       disp("   SrcPort     "+ string(l.src(2)))
       disp("   DstBlock     "+l.dest(1))
       disp("   DstPort     "+string(l.dest(2)))
       disp("     }")
     else
       disp("Block {")
       disp("   BlockType    Split")
       disp("   Blockname   "+l)
       disp("      }")
     end
  end
endfunction

// here start an example corresponding to the line:
//        Line {
//	      SrcBlock		      "Transfer Fcn2"
//	      SrcPort		      1
//	      Points		      [40, 0]
//	      Branch {
//		DstBlock		"Sum3"
//		DstPort			2
//	      }
//	      Branch {
//		Points			[0, 50; 110, 0; 0, 0]
//		Branch {
//		  DstBlock		  "Gain6"
//		  DstPort		  1
//		}
//		Branch {
//		  Points		  [0, 45]
//		  Branch {
//		    DstBlock		    "Sum5"
//		    DstPort		    1
//		  }
//		  Branch {
//		    DstBlock		    "Goto"
//		    DstPort		    1
//		  }
//		}
//	      }
//	    }


Branch1=struct()
Branch2=struct()
Branch3=struct()
Branch4=struct()
Branch5=struct()
Branch6=struct()
Line=struct()


Branch5.dest=list("Sum5",1);
Branch6.dest=list("Goto",1);

Branch4.points=[0, 45];
Branch4.branches=list(Branch5,Branch6);


Branch3.dest=list("Gain6",1);

Branch1.dest=list("Sum3",2);

Branch2.points=[0, 50; 110, 0; 0, 0];
Branch2.branches=list(Branch3,Branch4);

 Line.src=list("Transfer Fcn2",1);
 Line.points=[40, 0];
 Line.branches=list(Branch1,Branch2);


main(Line)


