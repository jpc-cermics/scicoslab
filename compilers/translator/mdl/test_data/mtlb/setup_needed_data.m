%  Set up needed data if it doesn't exist:
if ~exist('omegalow')
      omegalow  = 1;
      numoctaves = 10;
end

%  Set A,B, C and d values:
n      = 0:numoctaves-1;
n      = 2.^n;
p      = omegalow*n;
z      = sqrt(2)*p;
A      = diag(-p);
for i  = 1:numoctaves-1
    A  = A+diag(p(i:end-1)-z(i:end-1),-i);
end
B      = (z-p)';
C      = ones(size(B))';
d      = 1;

% Convert to digital system
samptime = 0.05;
amptime,'tustin')
dsys = c2d(sys,samptime,'tustin');


% Set sample time for white noise and Spectrall
%   estimate to be 4 times greater than the
%   highest frequency in the 1/f  generation.

sample_time = 0.5*pi/p(end);
