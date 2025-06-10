function t28
t = (0:99)'/100;
x = [2+cos(2*pi*10*t),(-1).^(0:99)'];
p = bandPower(x,100,[0 10 50]);
assert(max(abs(p-[4 0;.5 1]),[],'all')<1e-10)
assert(max(abs(sum(p)-mean(x.^2)))<1e-10)
end
