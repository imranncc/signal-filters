function r = blinkDemo(draw)
a = (0:200)'/100;
b = (0:150)'/125;
h = [12+a, .4*exp(-((a-.8)/.09).^2)];
v = [31+b, -exp(-((b-.5)/.06).^2)];
r = blinkAxes(h,v,-1);
if nargin==0 || draw
    figure('Name','Independent fictional blink trials')
    tiledlayout(2,1)
    nexttile
    plot(r.horizontal(:,1),[h(:,2) r.horizontal(:,2)])
    legend('Input convention','Reversed horizontal')
    ylabel('Amplitude (a.u.)'), xlabel('Horizontal elapsed time (s)')
    nexttile
    plot(r.vertical(:,1),r.vertical(:,2))
    ylabel('Amplitude (a.u.)'), xlabel('Vertical elapsed time (s)')
end
end
