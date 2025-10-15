function r = overlapDemo(draw)
% The same event train admits two incompatible source assignments.
fs = 200;
t = (0:799)'/fs;
fast = zeros(size(t));
slow = fast;
fast(51:100:end) = 1;
slow(51:200:end) = 1;
kernel = exp(-((-12:12)'/4).^2);
r.fast = conv(fast,kernel,'same');
r.slow = conv(slow,kernel,'same');
r.mixture = r.fast+r.slow;
alternate = fast;
alternate(51:200:end) = 2;
r.single = conv(alternate,kernel,'same');
r.rates = [beatIntervals(r.fast,fs).bpm beatIntervals(r.slow,fs).bpm ...
    beatIntervals(r.mixture,fs).bpm];
if nargin==0 || draw
    figure('Name','Ambiguous fictional sources')
    tiledlayout(2,1)
    nexttile
    plot(t,r.fast,t,r.slow,'--','LineWidth',1.3)
    legend('Fast train','Slow train')
    ylabel('Amplitude (a.u.)')
    nexttile
    plot(t,r.mixture,t,r.single,'--')
    legend('Two trains summed','One alternating train')
    xlabel('Time (s)'), ylabel('Amplitude (a.u.)')
end
end
