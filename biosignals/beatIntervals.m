function r = beatIntervals(x,fs)
% Positive, isolated local maxima in a single synthetic column.
validateattributes(x,{'double'},{'column','real','finite','nonempty'})
validateattributes(fs,{'double'},{'scalar','real','finite','positive'})
p = find(x(2:end-1)>x(1:end-2) & x(2:end-1)>x(3:end) & ...
    x(2:end-1)>0.4*max(0,max(x)))+1;
% Accept the strongest candidate first within the exclusion radius.
[~,order] = sort(x(p),'descend');
accepted = zeros(0,1);
for k = order(:)'
    if all(abs(p(k)-accepted)>=ceil(.30*fs))
        accepted(end+1,1) = p(k);
    end
end
r.samples = sort(accepted);
r.seconds = (r.samples-1)/fs;
r.rr = diff(r.seconds);
r.bpm = NaN;
if ~isempty(r.rr)
    r.bpm = 60/median(r.rr);
end
end
