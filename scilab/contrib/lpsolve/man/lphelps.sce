mode(-1)
path=get_absolute_file_path('builder.sce');

// convert man files to xml files: 
//dtd= SCI+'/man/man.dtd' 
addhelps=[path, "lpsolve"];

//formatman(addhelps(1,1),"xml",dtd);

//Now process the xml files to produce html files 
// update %helps for cross reference
%helps_save=%helps;
%helps=[%helps;addhelps];
//xmltohtml(addhelps(:,1),addhelps(:,2));

//To restore the previous help table:
//%helps=%helps_save
//erase temporary variables
clear %helps_save xmltohtml addhelps path formatman dtd get_absolute_file_path


