from matched import matched,np,require
from delay import delay
from chart import draw

def figure():
    x = np.linspace(.8,9.8,451)
    y = [delay(c,x) for c in matched()]
    require(np.ptp(y[0])<1e-6 and np.ptp(y[1])>1,'phase slope')
    return draw('delay','One passband, two kinds of delay',
                'The matched FIR delays every probe by 4.5 seconds. The IIR delay depends on frequency.',
                'Frequency (Hz)','Group delay (s)',x,y,['Matched FIR','Matched IIR'],[.8,2,4,6,8,9.8],[0,1,2,3,4,5])
