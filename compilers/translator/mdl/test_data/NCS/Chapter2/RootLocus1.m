%  Root Locus 1  --
%     Chapter 2 of Numerical Computing with Simulink (Vol. 1)
% Compute the root locus for the control system that controls the spring
% mass damper system with position feedback only.  The locus illustrates
% that this feedback control has litle effect on the damping -- it
% primarily changes the frequency of oscillation.  In the root locus plot
% the gain changes cause the roots to move along a vertical, a line that is
% along a constant zeta omega product (zeta is the damping ratio and omega
% is the undamped natural frequency of the original spring mass damper
% system.

% The Spring Mass Damper System in the text has the following state space
% model:

M = 10; K = 20; D = 2;
A = [0 1;-K/M -D/M];

% Initialize the array ev for storing the eigenvalues.
ev =[];

for Gain = 0:0.1:3              % The Gain for the root locus
ev = [ev eig(A-[0 0;Gain 0])];  % Get ev for closed loop system
end                             % Do you understand this calculation?

plot(real(ev),imag(ev),'x')     % Plot the values in the array
axis([-2.5 2.5 -2.5 2.5])
axis('square')
xlabel('Real Part of the Eigenvalues')
ylabel('Imaginary Part of the Eigenvalues')
grid