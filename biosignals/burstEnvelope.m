function y = burstEnvelope(x,width)
% Center an odd number of samples and normalize by actual support.
validateattributes(x,{'double'},{'column','real','finite','nonempty'})
validateattributes(width,{'double'},{'scalar','integer','positive','<=',numel(x)})
assert(mod(width,2)==1,'burst:width','Use an odd sample count.')
y = movmean(abs(x),width,'Endpoints','shrink');
end
