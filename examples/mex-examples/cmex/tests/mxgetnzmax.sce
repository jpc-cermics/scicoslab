A=zeros(7,3)
A(2,1)=10;
A(5,1)=20;
A(3,2)=30;
A(2,3)=40;
A(5,3)=50;
A(6,3)=60;
A=sparse(A);
A=mtlb_sparse(A)
mxgetnzmax(A)

