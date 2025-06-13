function [time,err] = settling(y,reference,fs,limit)
% Earliest time after the last tolerance violation in this observed record.
validateattributes(limit,{'double'},{'finite','nonnegative','scalar'})
validateattributes(fs,{'double'},{'positive','finite','scalar'})
assert(isequal(size(y),size(reference)) && ~isempty(y),'lab:shape','Need matching samples.')
err = max(abs(y-reference),[],2);
assert(all(isfinite(err)),'lab:finite','Invalid residual.')
last = find(err>limit,1,'last');
if isempty(last)
    time = 0;
elseif last==numel(err)
    time = NaN;
else
    time = last/fs;
end
end
