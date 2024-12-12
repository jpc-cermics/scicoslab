clear A;
A(2,3,4)=1; setfield(2,int32(getfield(2,A)),A); 
mxcalcsinglesubscript(A,[2,3,4])==1