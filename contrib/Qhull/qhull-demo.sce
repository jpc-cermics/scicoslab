function xdemo_(info,str)
	x_message([info;str]);
	set('figure_style','new');
	xbasc();
	execstr(str);
endfunction

strdemo=...
['ieee(2);   //Dont plot NaN;';
'P=rand(2,10);  //P=[x coordinates;y coordinates] of 10 points;';
'plot(P(1,:),P(2,:),''bx'')  //display the 10 points color blue, mark=x (cross);';
'[V,E,N,O] = qhull(P);   //Invoke qhull;';
'xv=V(1,:);yv=V(2,:);xv($+1)=xv(1);yv($+1)=yv(1);';
'plot(xv,yv);  //Display of the (closed) convex hull;';
'[W,slopes,gam,bet]=lowerhull(V);';
'plot(W(1,:),W(2,:),''r'')   //Display the lower hull in red;';
'ieee(0);'];

xdemo_(" ",strdemo);
