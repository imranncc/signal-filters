function [state,result] = acceptBlock(st,x,offset)
state = st;
result = struct('status','accepted','fir',[],'iir',[]);
if offset<st.next
    result.status = 'replay';
elseif offset>st.next
    result.status = 'gap';
elseif isempty(x) || size(x,2)~=size(st.z,2) || any(~isfinite(x(:)))
    result.status = 'invalid';
else
    [result.fir,result.iir,state] = streamBlock(st,x,offset);
end
end
