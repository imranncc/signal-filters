function r = eegCase
% A narrow interferer between the two stop edges.
fs = 200;
t = (0:60*fs-1)'/fs;
x = sin(2*pi*10*t) + .4*cos(2*pi*49.5*t);
[b,sos] = readDesign('eeg');
r = compareTraces(x,fs,b,sos,10,49.5);
end
