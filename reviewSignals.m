function report = reviewSignals
% Run the MATLAB suite and return a portable, synthetic comparison record.
root = fileparts(mfilename('fullpath'));
old = path;
restore = onCleanup(@() path(old));
addpath(root,fullfile(root,'lab'),fullfile(root,'examples'))
checkSignals
for k=17:35
    feval(sprintf('t%d',k))
    fprintf('Lab %d passed\n',k)
end
report = labReport;
report.edges = edgeProbes;
report.gains = demoSignals;
end
