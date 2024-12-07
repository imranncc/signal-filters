function rows = demoSignals
% One line per channel. Both gain columns use a linear amplitude ratio.
rows = [];
cases = {@eegCase,@pairCase,@flowCase,@forceCase};
fprintf('case channel FIR-keep IIR-keep FIR-stop IIR-stop FIR-delay(s)\n')
for k = 1:numel(cases)
    r = cases{k}();
    for j = 1:size(r.raw,2)
        row = [r.gain.fir(1,j),r.gain.iir(1,j),r.gain.fir(2,j), ...
               r.gain.iir(2,j),r.delaySamples/r.fs];
        fprintf('%s %d %.6g %.6g %.6g %.6g %.3f\n',func2str(cases{k}),j,row)
        rows(end+1,:) = row; %#ok<AGROW>
    end
end
end
