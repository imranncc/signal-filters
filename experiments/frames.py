"""Short-time spectra with explicit sample support and no padded end frames."""
from matched import np,require

def frames(x,fs,n=128,overlap=96,nfft=2048):
    x = np.asarray(x)
    require(x.ndim==1 and np.isrealobj(x) and np.isfinite(x).all(),'finite real channel')
    require(all(type(v) is int for v in (n,overlap,nfft)) and n>=4 and len(x)>=n
            and 0<=overlap<n and nfft>=n and np.isfinite(fs) and fs>0,'frame support')
    start = np.arange(0,len(x)-n+1,n-overlap)
    rows = x[start[:,None]+np.arange(n)]
    w = np.blackman(n)
    a = abs(np.fft.rfft(rows*w,n=nfft,axis=1))/sum(w)
    a[:,1:(nfft+1)//2] *= 2
    return (start+(n-1)/2)/fs,np.fft.rfftfreq(nfft,1/fs),a

def check():
    t,f,a = frames(np.ones(201),200)
    require(a.shape==(3,1025) and f[-1]==100,'partial tail')
    np.testing.assert_allclose(t,[.3175,.4775,.6375])
    np.testing.assert_allclose(a[:,0],1)
    for opts in [{'overlap':128},{'nfft':64}]:
        try:
            frames(np.ones(201),200,**opts)
        except ValueError:
            continue
        raise RuntimeError('bad framing accepted')
    return [len(t),float(f[1])]
