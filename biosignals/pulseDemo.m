function r = pulseDemo(draw)
fs = 200;
t = (0:999)'/fs;
x = .025*sin(2*pi*t);
for center = [.4 1.2 2 3.6 4.4]
    x = x + exp(-((t-center)/.025).^2) + .55*exp(-((t-center-.16)/.04).^2);
end
r = beatIntervals(x,fs);
if nargin==0 || draw
    figure('Name','Fictional ECG')
    plot(t,x,r.seconds,x(r.samples),'o')
    xlabel('Time (s)'), ylabel('Amplitude (a.u.)')
    title(sprintf('Median interval rate %.1f bpm',r.bpm))
end
end
