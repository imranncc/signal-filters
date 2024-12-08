function t27
t = (0:149)'/100;
x = 8+2*cos(2*pi*10.27*t+.3)+.4*sin(2*pi*11.13*t);
[a,p,e] = fitTones(x,100,[10.27 11.13]);
assert(max(abs(a-[2;.4]))<1e-10 && abs(p(1)-.3)<1e-10 && e<1e-10)
try
    fitTones(x,100,[10 10])
    error('Duplicate frequencies accepted')
catch err
    assert(strcmp(err.identifier,'lab:rank'))
end
end
