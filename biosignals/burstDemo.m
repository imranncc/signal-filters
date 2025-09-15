function r = burstDemo(draw)
t = (0:999)'/500;
x = sin(2*pi*80*t).*(.1 + (t>=.3 & t<.8) + (t>=1.3 & t<1.4));
r.fast = burstEnvelope(x,51);
r.slow = burstEnvelope(x,251);
% Compare identical window lengths with and without future samples.
r.trailing = movmean(abs(x),[50 0]);
r.first = [t(find(r.fast>.25,1)) t(find(r.trailing>.25,1))];
if nargin==0 || draw
    figure('Name','Fictional EMG')
    plot(t,x,'Color',[.7 .75 .8]), hold on
    plot(t,[r.fast r.slow r.trailing],'LineWidth',1.6)
    legend('Carrier','51 centered','251 centered','51 trailing')
    xlabel('Time (s)'), ylabel('Amplitude (a.u.)')
end
end
