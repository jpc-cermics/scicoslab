src = vide | port
points = vide | xy array
dest = vide | port | branch list
port = Block
       Port
branch = branch-type 
         src
         points
         dest
branch_type = vide | SRC-SRC | SRC-DEST | DEST-SRC | DEST-DEST
line = linetype
       src
       points
       dest
linetype = vide | Connection


function res=lineparse(line)
  select line.linetype
  case vide:
    res=reglineparse(line,list())
  case Connection:
    res=implineparse(line)
  else
    error(line.linetype + ": unknown line type.")
  end
endfunction

function [lines,blks]=implineparse(line,lines,blks)
    src=line.src
    points=line.points
    if src==vide then
      split=get_new_split()
      blks($+1)=split
      split.position = [points(1,:),points(1,:)]
      line.src=new_port(Block=split,Port=1)  // Port=Rconn1
      line.points=points(2:$,:)
   end
      
    dest=line.dest
    if dest==vide then 
      split=get_new_split()
      blks($+1)=split
      split.position = [%nan,%nan,%nan,%nan]
      line.dest=new_port(Block=split,Port=1)  // Port=Lconn1
    end
    lines($+1)=line

    branches=line.branches
    num_branches = size(branches)
    for i=1:num_branches 
      line1 = branches(i)
      select line1.type
      case SRC-SRC:
         line1.src=line.src  //must change port #
      case SRC-DEST:
         line1.dst=line.src  //must change port #
      case DEST-SRC:
         line1.src=line.dst  //must change port #
      case DEST-DEST:
         line1.dst=line.dst  //must change port #
      end
      [lines,blks]=implineparse(line1,lines,blks)
    end
endfunction


function res=reglineparse(line,res)
    src=line.src
    points=line.points
    dest=line.dest
    if dest.type=port then 
       res($+1)=line
       return,
    else
       split=get_new_split()
       line.dest=new_port(Block=split,Port=1)
       res($+1)=line
       num_branches = size(dest.branches)
       for i=1:num_branches 
         branch = dest.branches(i)
         branch.src = split
         res=reglineparse(branch,res)
       end
    end
endfunction



