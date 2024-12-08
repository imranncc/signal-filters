from matched import np,require

def check():
    t = np.arange(200)/100
    x = 2+np.sin(4*np.pi*t)+4*(t>=1)
    crop = x[:100]
    variants = [(x-x.mean())[:100],crop-crop.mean()]
    dc = [float(y.mean()) for y in variants]
    np.testing.assert_allclose(dc,[-2,0],atol=1e-12)
    padded = [np.fft.rfft(y,200)/len(y) for y in variants]
    require(abs(padded[0][1]-padded[1][1])>1,'missed leakage from the DC step')
    return dc
