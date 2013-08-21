%%*******************************************************************
%% schurmat_lblk: 
%%
%% SDPT3: version 3.0 
%% Copyright (c) 1997 by
%% K.C. Toh, M.J. Todd, R.H. Tutuncu
%% Last modified: 2 Feb 01
%%*******************************************************************

   function [schur,UU,VV] = schurmat_lblk(blk,Avec,schur,UU,VV,p,dd);
   
   n = sum(blk{p,2});  
   [decolidx,spcolidx] = checkdense(Avec{p}'); 
   if ~isempty(decolidx); 
      len = length(decolidx); 
      tmp = (spdiags(sqrt(dd{p}(decolidx)),0,len,len)*Avec{p}(decolidx,:))'; 
      UU = [UU tmp]; 
      VV = [VV tmp]; 
      dd{p}(decolidx) = zeros(len,1); 
   end
   schur = schur + Avec{p}' *spdiags(dd{p},0,n,n) *Avec{p}; 
%%*******************************************************************
endfunction
 
