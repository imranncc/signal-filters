function t23
x = 3*cos(2*pi*8*(0:63)'/64);
for w = {'rect','hann'}
    [f,a] = windowSpectrum(x,64,256,w{1});
    assert(abs(a(f==8)-3)<1e-12 && f(2)==.25)
end
end
