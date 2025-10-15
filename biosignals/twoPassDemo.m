function r = twoPassDemo(draw)
% A short symmetric bandpass with zeros at DC and Nyquist.
fs = 120;
t = (0:479)'/fs;
b = [-.25 0 .5 0 -.25];
x = sin(2*pi*15*t) + sin(2*pi*30*t);
one = firTrace(b,x);
two = flipud(firTrace(b,flipud(one)));
keep = 9:472;
r.time = t(keep);
r.traces = [x(keep) one(keep+2) two(keep)];
[f,a] = spectrum(r.traces,fs,'half');
r.gains = a(f==15 | f==30,2:3);
% A reverse pass cannot recover the tail discarded by the first pass.
impulses = zeros(32,2);
impulses(16,1) = 1;
impulses(end,2) = 1;
both = @(u) flipud(firTrace(b,flipud(firTrace(b,u))));
r.truncated = both(impulses);
extended = both([impulses;zeros(numel(b)-1,2)]);
r.extended = extended(1:32,:);
if nargin==0 || draw
    figure('Name','Interior response')
    tiledlayout(2,1)
    nexttile
    plot(r.time,r.traces), xlim([.1 .35])
    xlabel('Time (s)'), ylabel('Amplitude (a.u.)')
    legend('Input','Delay corrected','Forward and reverse')
    nexttile
    stem(26:32,[r.truncated(26:end,2) r.extended(26:end,2)])
    legend('Truncated','Tail retained','Location','northwest')
    xlabel('Sample'), ylabel('Impulse response')
end
end
