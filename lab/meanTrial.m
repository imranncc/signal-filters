function q = meanTrial(x,fs)
[f,a] = spectrum(x,fs,'full');
[~,b] = spectrum(x-mean(x,1),fs,'full');
q = [a(f==0,:); b(f==0,:); max(abs(a(f~=0,:)-b(f~=0,:)),[],1)];
end
