function peaks = headroom(s,g,x)
% Internal peak before the terminal gain. A final output can hide overload.
foldScales(s,g);
peaks = zeros(1,size(s,1)+1);
for i=1:size(s,1)
    x = cascade(s(i,:),x*g(i));
    peaks(i) = max(abs(x(:)));
end
peaks(end) = max(abs(x(:)*g(end)));
end
