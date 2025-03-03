function t26
t = (0:100)'/100;
x = [5+sin(2*pi*2.4*t), -3+cos(2*pi*4*t)];
q = meanTrial(x,100);
assert(all(q(1,:)>2) && all(q(2:3,:)<1e-12,'all'))
end
