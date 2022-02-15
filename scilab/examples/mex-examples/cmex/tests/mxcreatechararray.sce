 w=mxcreatechararray();

function ww=disp_ascii(w1)
//matrix of ascii codes to string column vector.
ww=[];
for k=1:size(w1,1)
ww=[ww;ascii(double(w1(k,:)))];
end
endfunction

disp_ascii(w(:,:,1))
disp_ascii(w(:,:,2))
