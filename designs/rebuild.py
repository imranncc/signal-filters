"""Print candidate coefficient tables into a new, empty directory."""
from pathlib import Path
import sys
import numpy as np
from scipy import signal

# name, rate, reject middle, FIR edges, IIR edges, FIR length
cases = [
    ('eeg', 200, True, [48,49,50,51], [48,49,50,51], 701),
    ('pair', 500, True, [45,49,51,55], [45,49,51,55], 801),
    ('flow', 100, False, [.15,.5,10,10.3], [.15,.7,10,11], 1501),
    ('force', 100, False, [.15,.65,10,10.5], [.5,.6,10,10.5], 901),
]

def design(rate, notch, fir, iir, taps):
    b = signal.firwin(taps, [47,53], pass_zero=True, fs=rate, window=("kaiser", 8)) if rate == 500 else signal.remez(taps, [0,*fir,rate/2],
                     [1,0,1] if notch else [0,1,0],
                     weight=[1,40,1] if notch else [60,1,600],
                     fs=rate, grid_density=20)
    outside, inside = iir[::3], iir[1:3]
    wp, ws = (outside, inside) if notch else (inside, outside)
    sos = signal.iirdesign(wp, ws, .5 if notch else 1, 60,
                           ftype='butter' if notch else 'cheby2',
                           fs=rate, output='sos')
    return b, sos

if __name__ == '__main__':
    dest = Path(sys.argv[1])
    dest.mkdir()
    for name, *args in cases:
        for kind, values in zip(('fir','sos'), design(*args)):
            np.savetxt(dest / (name+'_'+kind+'.txt'), values, fmt='%.17g')
