//Linux example

link('/usr/lib64/libcblas.so','dcopy');
//pkg-config --libs cblas
x=rand(1,5);
n=5;incx=1;incy=1;
y=call('dcopy',n,1,'i',x,2,'d',incx,3,'i',incy,5,'i','out',[1,5],4,'d');

//with dcopy as a C function:
link('/usr/lib64/libcblas.so','dcopy_','C');
x=rand(1,5);
n=5;incx=1;incy=1;
y=call('dcopy_',n,1,'i',x,2,'d',incx,3,'i',incy,5,'i','out',[1,5],4,'d');

ulink(0)   //unlink libcblas
link('/usr/lib64/libcblas.so');   //relink libcblas, libclas is number 0
link(0,['dcopy','daxpy'])   //add two entry points in libcblas
//same as link('/usr/lib64/libcblas.so',['dcopy','daxpy']); 

x=rand(1,5);
n=5;incx=1;incy=1;
y=call('dcopy',n,1,'i',x,2,'d',incx,3,'i',incy,5,'i','out',[1,5],4,'d');
