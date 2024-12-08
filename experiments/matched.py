"""A common 100 Hz specification for comparing causal bandpasses."""
from pathlib import Path
import numpy as np
from scipy import signal

ROOT = Path(__file__).resolve().parents[1]

def table(name, kind):
    return np.loadtxt(ROOT/'tables'/f'{name}_{kind}.txt')

def matched():
    b = signal.firwin(901,[.425,10.5],window=('kaiser',7.5),fs=100,pass_zero=False)
    return b, table('flow','sos')

def response(coefs, hz, fs=100):
    if coefs.ndim == 1:
        return signal.freqz(coefs, worN=hz, fs=fs)[1]
    return signal.freqz_sos(coefs, worN=hz, fs=fs)[1]

def require(valid, message):
    if not valid:
        raise ValueError(message)

def limits(c):
    f = np.unique(np.r_[np.linspace(0,50,32769),.15,.7,10,11])
    a = np.abs(response(c,f))
    stop = max(a[(f<=.15)|(f>=11)])
    deviation = max(abs(20*np.log10(a[(f>=.7)&(f<=10)])))
    require(stop<=.00100001 and deviation<=1.00001,'band limits')
    return [float(stop),float(deviation)]

def check():
    b,s = matched()
    metrics = [limits(x) for x in (b,s)]
    try:
        limits(np.array([1.]))
    except ValueError:
        return metrics
    raise RuntimeError('Bypass escaped rejection')

if __name__=='__main__':
    print(check())
