function ratios = resolutionTrial
% A deeper valley distinguishes two tones from a single lobe.
ratios = zeros(1,2);
for k=1:2
    n = 64*4^(k-1);
    t = ((0:n-1)'-(n-1)/2)/64;
    x = cos(2*pi*10*t)+cos(2*pi*10.5*t);
    [f,a] = windowSpectrum(x,64,1024,'rect');
    ratios(k) = a(f==10.25)/mean(a(f==10|f==10.5));
end
end
