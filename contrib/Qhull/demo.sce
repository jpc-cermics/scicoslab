//
P=rand(2,10);
[V,E,N,O] = qhull(P);
x=P(1,:);y=P(2,:);
plot2d(x',y',-1)
xv=V(1,:);yv=V(2,:);//xv($+1)=xv(1);yv($+1)=yv(1);
plot2d(xv',yv');
//plot2d(N(1,:)',N(2,:)');
[W,slopes,gam,bet]=lowerhull(V);
plot(W(1,:)',W(2,:)','r')



