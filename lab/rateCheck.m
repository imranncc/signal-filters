function [gain,actual] = rateCheck(s,nominal,observed,hz)
% A physical tone at observed rate lands at an equivalent design frequency.
actual = sectionResponse(s,observed,hz);
gain = [abs(sectionResponse(s,nominal,hz)),abs(actual)];
end
