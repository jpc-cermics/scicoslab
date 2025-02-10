function [W,slopes,gam,bet]=lowerhull(V)
//slopes=-N(1,:)./N(2,:)
xmax=max(V(1,:));xmin=min(V(1,:));
[un,qM]=find(V(1,:)==xmax);[deux,qm]=find(V(1,:)==xmin);
ymin=V(2,qm);ymax=V(2,qM)
TF=zeros(1,size(V,2));
for k=1:size(V,2)
xt=V(1,k);yt=V(2,k);
a=(ymax-ymin)/(xmax-xmin);
tst=yt-ymin-a*(xt-xmin);//disp((yt-ymin)/(xt-xmin));
if tst<=%eps then TF(1,k)=1;end
end
TB=(TF==1)
W=V(:,TB);
[pp,qq]=sort(-W(1,:));
W=W(:,qq);
slopes=diff(W(2,:))./diff(W(1,:));
[n,d]=rat(slopes);gam=[-n;d];
bet=W(2,1:$-1)-slopes.*W(1,1:$-1);
endfunction

