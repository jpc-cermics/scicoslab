// Example 1 from the lp_solve distribution
f = [-1,2]';
A = [2,1;-4,4];
b = [5,5];
e = -[1,1];
xint = [1,2];

[v,x] = lp_solve(f,sparse(A),b,e,[],[],xint)

disp("End of Ex1. Expected Solution: v=3, x=[1, 2]. Press any key to continue.");