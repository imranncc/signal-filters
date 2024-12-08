"""Phase slope from symmetric frequency probes in the passband."""
from matched import response, matched, require, np

def delay(c,f,step=.0001):
    left,right = (response(c,f+d) for d in (-step,step))
    require(np.all(np.minimum(abs(left),abs(right))>.5),'weak response')
    return -np.angle(right*left.conj())/(4*np.pi*step)

def check():
    f = np.array([.8,2,5,9.8])
    b,s = matched()
    d = delay(s,f)
    np.testing.assert_allclose(delay(b,f),4.5,atol=1e-7)
    np.testing.assert_allclose(d,delay(s,f,step=.00005),atol=1e-5)
    require(np.ptp(d)>.2,'constant IIR delay assumed')
    return d.tolist()

if __name__=='__main__':
    print(check())
