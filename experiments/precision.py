"""Measure the price of rounding near-unit poles."""
from matched import table, require, np, response

def radius(s):
    return max(max(abs(np.roots(row[3:]))) for row in s)

def check():
    s = table('force','sos')
    full = radius(s)
    coarse = radius(s.round(2))
    require(full<1 and coarse>=1,'rounding control did not reach unit circle')
    f = np.array([.6,1.5,10.])
    delta = max(abs(response(s,f)-response(s.astype('float32').astype(float),f)))
    require(0<delta<.01,'unexpected single precision drift')
    return [float(full),float(coarse),float(delta)]

if __name__=='__main__':
    print(check())
