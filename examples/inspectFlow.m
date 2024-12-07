function data = inspectFlow(draw)
r = flowCase;
hz = [.1 .5 2];
data = zeros(3,3);
for k = 1:3
    data(k,:) = [hz(k),toneGain(r.raw,r.fir,r.fs,hz(k),20), ...
                 toneGain(r.raw,r.iir,r.fs,hz(k),20)];
end
if draw
    figure('Name','Fictional blood-flow velocity')
    tiledlayout(2,1)
    nexttile
    [t,x,y] = alignFir(r);
    view = t>=300 & t<302;
    plot(t(view),[x(view),y(view)])
    xlabel('Time (s)')
    ylabel('Arbitrary units')
    legend('Raw','Centered FIR')
    nexttile
    bar(categorical({'0.1','0.5','2'}),data(:,2:3))
    xlabel('Probe (Hz)')
    ylabel('Amplitude ratio')
    legend('FIR','IIR')
end
end
