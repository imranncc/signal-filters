from matched import np,require
from chart import draw

def figure():
    f = np.arange(128,201)/16
    curves = []
    for n in (64,256):
        t = (np.arange(n)-(n-1)/2)/64
        x = np.cos(20*np.pi*t)+np.cos(21*np.pi*t)
        curves.append(abs(np.fft.rfft(x,1024)[128:201])*2/n)
    ratios = [a[36]/np.mean(a[[32,40]]) for a in curves]
    require(ratios[0]>1 and ratios[1]<1e-10,'resolution')
    return draw('padding','Padding cannot replace a longer observation',
                'Both traces use a 1024-point FFT. Only the four-second record separates the 10 and 10.5 Hz tones here.',
                'Frequency (Hz)','Amplitude',f,curves,['1 second','4 seconds'],[8,9,10,10.5,11,12,12.5],[0,.5,1,1.5,2])
