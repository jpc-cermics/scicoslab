//================================
//
// Copyright INRIA/ENPC
// Scilab team
// 
//================================

function demolist=initial_demos_tables()
	demolist=[
		'Introduction to SCICOSLAB','basic/intro/dem01.dem';
		'Graphics','graphics/graphics.dem';
		'Simulation','simulation/simulation.dem'
		'Control','control/control.dem'
		'Signal Processing','signal/signal.dem';
		'Optimization','optimization/optimization.dem';
		'Graph & Networks','metanet/meta.dem';
		'Scicos','scicos/scicos.dem';
		'Random','random/random.dem';
	    	'Maxplus demos','maxplus/maxplus.dem';
		'Examples of graphic functions','graphics/dessin.dem';
		'Misc plots','graphics/xdemo.dem';
		'Dialogs ...','dialog/dialog.dem';
		'A big tour','loop_demo/loop.sce';
	];
	
	if with_tk() then
		demolist = cat(1,demolist,['TK/TCL demos','tk/tk.dem']);
	end
	
	demolist(:,2)='SCI/demos/'+demolist(:,2);
	
endfunction
