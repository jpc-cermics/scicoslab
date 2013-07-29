figure(1)
alph = 1100/20000;

thd = -0.25:.001:0;
th1 = thd.^2/(2*alph);
thd = 0.001:.001:0.25;
th2 = thd.^2/(-2*alph);
thd = -0.25:.001:0.25;

th = [th1-5*pi/180 th2+5*pi/180];
plot(th,thd)
grid
hold on
th = [th1+5*pi/180 th2-5*pi/180];
plot(th,thd)
grid