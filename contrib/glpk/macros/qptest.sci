// QP test problem. Demo file
//
//clc;

printf('----------------------------------\n');
printf('Problem #1:\n');
printf(' \n');
printf('min x1^2 + x^2  - 3*x1 - 1/4*x2\n');
printf(' \n');
printf('subject to\n');
printf(' |x1|+|x2| <= 1\n');
printf('----------------------------------\n');

H=2*eye(2);
q=[-3,-1/4]';
A=[1 ,1;1 ,-1;-1 ,1;-1 ,-1];
b=ones(4,1);

[x, obj, lambda, info] = qpng (H, q, A, b)

pause;
//clc

printf('----------------------------------\n');
printf('Problem #2:\n');
printf(' \n');
printf('min 4*x1^2 + 1 x1*x2 + 4*x2^2 + 3*x1 ? 4*x2\n');
printf(' \n');
printf('s.t. x1+x2 <= 5\n');
printf('     x1-x2 == 0\n');
printf('     x1 >= 0\n');
printf('     x2 >= 0\n');
printf('----------------------------------\n');

H=[8 1;1 8];
q=[3 ,-4]';
A=[1 1; 1 -1];
b=[5 0]';
ctype=['U','E'];
lb=[0 0]';
ub=[];

[x, obj, lambda, info] = qpng (H, q, A, b,ctype,lb,ub);
pause;
//clc

printf('----------------------------------\n');
printf('Problem #3:\n');
printf(' \n');
printf('min .5*x1''*H*x + q''*x\n');
printf(' \n');
printf('s.t. -2.5 <= x1 <= 2.5\n');
printf('----------------------------------\n');

H=[.16 -1.2 2.4 -1.4;
   -1.2 12.0 -27.0 16.8;
   2.4 -27.0 64.8 -42.0;
   -1.4 16.8 -42.0 28.0];
q=[5.04 -59.4 146.4 -96.6]';
A=[-1 0 0 0; 1 0 0 0];
b=[2.5; 2.5];

[x, obj, lambda, info] = qpng (H, q, A, b)

pause;
//clc

printf('----------------------------------\n');
printf('Problem #4:\n');
printf(' Solve a portfolio example. \n');
printf(' See Section 13.7 of ""Applications of optimization with Xpress-MP"".\n');
printf('----------------------------------\n');

H=[4 3 -1 0;
   3 6 1 0;
   -1 1 10 0;
   0 0 0 10];
q=[];
A=[1 1 1 1;
   8 9 12 7];
b=[1; 7];
ctype=['E', 'L'];
lb=zeros(4,1);
ub=[];

[x, obj, lambda, info] = qpng (H, q, A, b, ctype, lb, ub)

pause;
// clc

printf('----------------------------------\n');
printf('Problem #5:\n');
printf(' An indefinite QP problem is not solved x*=(3, 25/4). \n');
printf(' \n');
printf('min .5*x1^2 - .5*x2^2\n');
printf(' \n');
printf('s.t. x2 >= 0\n');
printf('s.t. x1+x2 >= 2\n');
printf('s.t. -5x1+4x2 <= 10\n');
printf('s.t. x1 <= 3\n');
printf('----------------------------------\n');

H=[1 0;0 -1];
q=[];
A=[0 1;1 2;-5 4;1 0];
b=[0 2 10 3]';
ctype=char(['L', 'L', 'U', 'U']);

[x, obj, lambda, info]=qpng(H, q, A, b)
