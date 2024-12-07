function phi = transferPhase(x,y,fs,hz)
% Wrapped output minus input phase in radians on a coherent tail.
toneGain(x,y,fs,hz,20);
rows = size(x,1)-20*fs+1:size(x,1);
[~,~,a] = spectrum(x(rows,:),fs,'half');
[~,~,b] = spectrum(y(rows,:),fs,'half');
k = round(hz*20)+1;
phi = angle(exp(1i*(b(k,:)-a(k,:))));
end
