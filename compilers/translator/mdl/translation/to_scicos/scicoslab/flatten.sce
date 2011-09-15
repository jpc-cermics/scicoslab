
global i;
i=0;

function res = line_flatten(line,res)
  src=line.src   
//  points=line.points
  if isfield(line,"branches") then
    branches = line.branches  // empty if no branches (simple line)
    split=get_new_split()
    line.dest=new_port(split,1)  // create a simple line
    res($+1)=split   // add the new split to the result
    num_branches = size(branches)  // there are surely branches here
    for i=1:num_branches 
       branch = branches(i)  // see branch as a line
       branch.src = list(split,i)  // add the missing source to branch
       res=line_flatten(branch,res)
    end
  elseif isfield(line,"dest") then
     res($+1)=line;
     return
  else
     error("A source has no corresponding branch or destination.")
  end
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


