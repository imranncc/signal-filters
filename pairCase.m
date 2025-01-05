function r = pairCase
fs = 500;
t = (0:60*fs-1)'/fs;
a = sin(2*pi*12*t);
m = cos(2*pi*50*t);
x = [a+.4*m, .25*a-.8*m];
[b,sos] = readDesign('pair');
r = compareTraces(x,fs,b,sos,12,50);
end
