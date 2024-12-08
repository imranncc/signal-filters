"""Compare finite impulse transforms with direct section evaluation."""
from matched import table, require, response, signal, np

def error(n):
    s = table('force','sos')
    x = np.zeros(n)
    x[0] = 1
    bins = np.array([0,6,15,100,160])*(n//1000)
    h = np.fft.rfft(signal.sosfilt(s,x))[bins]
    return float(max(abs(h-response(s,bins*100/n))))

def check():
    short,long = error(1000),error(40000)
    require(short>.001 and long<1e-8,'impulse truncation')
    return [short,long]

if __name__=='__main__':
    print(check())
