function value = bandPower(x,fs,edges)
% Half-open bands, except for an upper endpoint exactly at Nyquist.
validateattributes(edges,{'double'},{'increasing','vector','nonnegative','<=',fs/2})
[f,a] = spectrum(x,fs,'full');
value = zeros(numel(edges)-1,size(x,2));
for k=1:size(value,1)
    upper = edges(k+1);
    mask = abs(f)>=edges(k) & (abs(f)<upper | (upper==fs/2 & abs(f)==upper));
    value(k,:) = sum(a(mask,:).^2,1);
end
end
