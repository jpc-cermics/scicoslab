// This is the builder.sce
// must be run from this directory
chdir('src/libcdd');
exec('builder.sce');
chdir('../..');

chdir('src');
exec('builder.sce');
chdir('../');



