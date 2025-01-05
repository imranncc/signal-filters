function [b,sos] = readDesign(name)
assert(ischar(name) && ~isempty(regexp(name,'^[a-z]+$','once')), ...
    'signals:name','Use a lowercase design name.')
root = fullfile(fileparts(mfilename('fullpath')),'tables');
b = load(fullfile(root,[name '_fir.txt']),'-ascii');
sos = load(fullfile(root,[name '_sos.txt']),'-ascii');
end
