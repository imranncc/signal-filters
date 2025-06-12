function state = startStream(b,s,channels)
validateattributes(channels,{'double'},{'integer','scalar','positive','finite'})
firTrace(b,[1;0]);
cascade(s,[1;0]);
state.b = b(:);
state.s = s;
state.f = zeros(numel(b)-1,channels);
state.z = zeros(2,channels,size(s,1));
state.next = 0;
end
