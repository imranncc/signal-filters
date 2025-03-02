function q = leakageTrial
x = cos(2*pi*10.35*(0:199)'/100);
kinds = {'rect','hann'};
for k=1:2
    [f,a] = windowSpectrum(x,100,2000,kinds{k});
    q(k,:) = [max(a(f>=14)),sum(a>.5*max(a))*(f(2)-f(1))];
end
end
