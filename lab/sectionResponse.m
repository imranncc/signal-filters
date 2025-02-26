function h = sectionResponse(s,fs,hz)
% Complex response including denominator scaling, one point per row.
validateattributes(fs,{'double'},{'positive','finite','scalar','real'})
validateattributes(hz,{'double'},{'vector','real','finite','>=',0,'<=',fs/2})
cascade(s,[0;0]);
v = exp((-2i*pi/fs)*hz(:)*(0:2));
h = prod((v*s(:,1:3)')./(v*s(:,4:6)'),2);
end
