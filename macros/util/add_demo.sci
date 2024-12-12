function add_demo(the_title,path)
  global demolist
  path=pathconvert(path,%f,%t)
  if fileinfo(path)==[] then  error('file: '+path+' do not exist'),end
  if isdir(path) then 
    error('second argument should give the path to a scilab script file'),
  end
  k=find(demolist(:,1)==the_title)
  if k==[] then
    demolist=[demolist;the_title,path]
  else
    k1=find(demolist(k,2)==path)
    if k1==[] then demolist=[demolist;the_title+' ('+string(size(k,'*'))+')',path],end
  end
endfunction
