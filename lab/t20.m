function t20
s = repmat([1 0 0 1 0 0],2,1);
x = [1;0];
a = headroom(s,[100 .01 1],x);
b = headroom(s,[1 1 1],x);
assert(a(end)==b(end) && max(a)==100*max(b))
end
