"""Compare the impulse peak and energy median with delay from phase slope."""
from matched import np, signal, require, matched

def locations(c):
    y = c if c.ndim==1 else signal.sosfilt(c,np.r_[1.,np.zeros(19999)])
    power = np.cumsum(y*y)
    return [int(np.argmax(abs(y))),int(np.searchsorted(power,power[-1]/2))]

def check():
    a,b = map(locations,matched())
    require(a==[450,450] and b[0]!=b[1],'delay metrics conflated')
    return [a,b]

if __name__=='__main__':
    print(check())
