function checkSignals
root = fileparts(mfilename('fullpath'));
old = path;
cleanup = onCleanup(@() path(old));
addpath(root,fullfile(root,'examples'),fullfile(root,'checks'))
files = dir(fullfile(root,'checks','test*.m'));
assert(numel(files)==14+isfile(fullfile(root,'examples','edgeProbes.m')),'signals:checks','Incomplete test suite.')
for k = 1:numel(files)
    i = sscanf(files(k).name,'test%d.m');
    feval(sprintf('test%02d',i))
    fprintf('Passed %02d\n',i)
end
end
