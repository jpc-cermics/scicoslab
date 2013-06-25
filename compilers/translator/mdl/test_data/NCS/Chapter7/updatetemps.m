function updatetemps(Tdata)

hGUI=evalin('base','hGUI');
h  = guidata(hGUI);
Tdata = double(Tdata);
set(h.text7,'String',num2str(fix(10*Tdata(1))/10));
set(h.text9,'String',num2str(fix(10*Tdata(2))/10));