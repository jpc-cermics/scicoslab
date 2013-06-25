Time = (0:.25:48)*3600;
Tmp = 50-0.75*Time/3600 - 5*sin(2*pi*Time/(24*3600)+pi/4)+randn(size(Time));
plot(Time,Tmp)
