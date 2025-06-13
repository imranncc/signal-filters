function report = labReport
% Recompute the small numerical examples in the review guide.
report.resolution = resolutionTrial;
report.leakage = leakageTrial;
r = forceCase;
ref = repmat(r.iir(end-199:end),160,1);
report.settledSeconds = settling(r.iir,ref,r.fs,1e-4);
report.earlyLate = startup(r);
for name = {'eeg','pair','flow','force'}
    [b,s] = readDesign(name{1});
    [m,k] = poleMargin(s);
    report.(name{1}) = [numel(b),size(s,1),m,k];
end
end
