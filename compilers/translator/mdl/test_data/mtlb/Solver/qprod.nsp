 //%***************************************************
 //% qprod: 
 //%       
 //% Input: A = [A1 A2 ... An]
 //%        x= [x1; x2; ...; xn]
 //% Output: [A1*x1 A2*x2 ... An*xn]
 //%
 //% SDPT3: version 3.0 
 //% Copyright (c) 1997 by
 //% K.C. Toh, M.J. Todd, R.H. Tutuncu
 //% Last modified: 10 Jun 02
 //%***************************************************
function Ax=qprod(pblk,A,x)
  if issparse(x);
    x = full(x);
  end; //% for spconvert
  n = length(x);
  jj = mexqprod(pblk);
  X = spconvert([(1: n)',jj,x]);
  Ax = A * X;
   //%***************************************************
endfunction
