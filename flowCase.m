function r = flowCase
% Add a slow drift and a probe between the lower pass edges.
fs = 100;
t = (0:320*fs-1)'/fs;
x = 3 + sin(2*pi*2*t) + .3*cos(2*pi*.1*t) + .6*sin(2*pi*.5*t);
[b,sos] = readDesign('flow');
r = compareTraces(x,fs,b,sos,2,.1);
end
