

function SetPosition
  f=gcf();
  f.figure_position = [0,0];
  //f.figure_size=[400,350]*0.9;
// default window size;
  wSize = [850,920];  
  f.figure_size = wSize ; //[850,950] ;
  toolbar(f.figure_id,'off') ;
endfunction
//------------------------------------------------------------
function SetPosition_old
  xset("wpos",0,0);
  // default window size;
  wSize = [850,920];
  xset('wdim', wSize(1), wSize(2) ) ;
  toolbar(0,'off') ;
endfunction
//------------------------------------------------------------
function SetPosition_Small
  xset("wpos",0,0);
// window size for the image demo
  wSize_Small = [850,492] ;
  xset('wdim', wSize_Small(1), wSize_Small(2) ) ;
  toolbar(0,'off') ;
endfunction
//------------------------------------------------------------
function removeBar()
  f = gcf();
  toolbar(f.figure_id,'off') ;
endfunction
//------------------------------------------------------------
