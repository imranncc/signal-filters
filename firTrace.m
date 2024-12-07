function y = firTrace(b,x)
validateattributes(b,{'double'},{'vector','finite','real','nonempty'})
validateattributes(x,{'double'},{'2d','finite','real','nonempty'})
assert(size(x,1)>1,'signals:rows','Samples go down rows.')
y = filter(b,1,x,[],1);
end
