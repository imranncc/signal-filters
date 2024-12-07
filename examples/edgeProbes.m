function rows = edgeProbes
% Probe design edges directly, independent of the example waveforms.
names = {'eeg','flow','force'};
rates = [200 100 100];
freq = [50 .6 .6];
rows = zeros(3,3);
for k = 1:3
    [b,s] = readDesign(names{k});
    z = exp(-2i*pi*freq(k)/rates(k));
    basis = [1;z;z^2];
    fir = abs(sum(b(:).*z.^(0:numel(b)-1)'));
    iir = abs(prod((s(:,1:3)*basis)./(s(:,4:6)*basis)));
    rows(k,:) = [freq(k),fir,iir];
end
end
