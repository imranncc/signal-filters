function a = exportAudit(s,g,fs,hz,target)
% Test three hypotheses against an independent complex calibration.
validateattributes(target,{'double'},{'finite','vector','nonempty'})
assert(numel(target)==numel(hz) && max(abs(target))>1e-8,'lab:target','Need an observable probe.')
b = foldScales(s,g);
choices = {s,b,foldScales(b,g)};
a.labels = {'matrix alone','one gain vector','twice scaled'};
for k=1:3
    h = sectionResponse(choices{k},fs,hz);
    a.error(k) = max(abs(h-target(:)))/max(abs(target));
end
a.matches = find(a.error<1e-8);
end
