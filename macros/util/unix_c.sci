function unix_c(cmd)
// unix_c - used for compilation 
// cmd - a character string
  
  if prod(size(cmd))<>1 then   error(55,1),end

  if MSDOS then
    if COMPILER=='mingw' & findcrosscompiler()=='gcc' then
      // Scilab for Windows run on Linux with wine: cmd.exe can not run
      // the linux programs (make, cross gcc) used to compile. We write a
      // shell script and run it with start /unix
      unix_c_wine(cmd);
      return
    end
  end
  
  shl=getshell();

  // done in scilab.star TMPDIR=getenv('TMPDIR')
  if MSDOS then 
    tmp=strsubst(TMPDIR,'/','\')+'\unix.out';
    if shl <> 'cmd' then
    	cmd1= cmd + ' > '+ tmp;
    else
      cmd1=cmd +'>'+ tmp +' 2>'+TMPDIR+'\unix.err';
    end
  else 
     cmd1='('+cmd+')>/dev/null 2>'+TMPDIR+'/unix.err;';
  end 
  
  stat=host(cmd1);
  
  select stat
   case 0 then
   case -1 then // host failed
    error(85)
  else 
    //sh failed
    if MSDOS then 
      if shl <> 'cmd' then
	error('unix_s: shell error');
      else
	msg=read(tmp,-1,1,'(a)');
	for i=1:size(msg,'*') do write(%io(2),'   '+msg(i));end
	msg=read(TMPDIR+'\unix.err',-1,1,'(a)');
	for i=1:size(msg,'*') do write(%io(2),'   '+msg(i));end
	error('unix_s: error during ``'+cmd+''''' execution')
	host('if exist '+TMPDIR+'\unix.err'+' del '+TMPDIR+'\unix.err');
      end
    else 
      msg=read(TMPDIR+'/unix.err',-1,1,'(a)');
      for i=1:size(msg,'*') do write(%io(2),'   '+msg(i));end
      error('unix_s: error during ``'+cmd+''''' execution')
    end 
  end
endfunction

function unix_c_wine(cmd)
// run cmd in the current directory with the linux shell (wine only)
// the status and the messages are read in files of the current directory.
  cwd=getlongpathname(getcwd());
  // Z: is the root of the linux file system
  d=strsubst(part(cwd,3:length(cwd)),'\','/');
  fsh=cwd+'\unix_c.sh';fst=cwd+'\unix_c.st';flog=cwd+'\unix_c.log';
  // mputl writes CR LF: the comments protect the end of the lines
  mputl(['cd '''+d+''' #';
	 '('+cmd+') > unix_c.log 2>&1 #';
	 'echo $? > unix_c.st #'],fsh);
  host('if exist '+fst+' del '+fst);
  host('start /wait /unix /bin/sh '+d+'/unix_c.sh');
  // start does not wait for the end of the linux program: we wait for
  // the status file (at most 10 minutes)
  for i=1:6000
    if fileinfo(fst)<>[] then break; end
    sleep(100);
  end
  sleep(100);
  stat='-1';
  if fileinfo(fst)<>[] then stat=stripblanks(read(fst,1,1,'(a)')); end
  msg=[];
  if fileinfo(flog)<>[] then msg=read(flog,-1,1,'(a)'); end
  host('del '+fsh+' '+fst+' '+flog);
  if stat<>'0' then
    write(%io(2),'   status '+stat);
    for i=1:size(msg,'*') do write(%io(2),'   '+msg(i));end
    error('unix_s: error during ``'+cmd+''''' execution')
  end
endfunction
