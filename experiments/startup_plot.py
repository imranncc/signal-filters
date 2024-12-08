from matched import table,signal,np,require
from chart import draw

def figure():
    t = np.arange(32000)/100
    x = 4+np.cos(3*np.pi*t)+.35*np.cos(6*np.pi*t)+.2*np.sin(32*np.pi*t)
    traces = [signal.lfilter(table('force','fir'),1,x),signal.sosfilt(table('force','sos'),x)]
    curves = []
    for y in traces:
        err = abs(y-np.tile(y[-200:],160))
        peaks = err.reshape(-1,100).max(axis=1)[:151]
        curves.append(20*np.log10(np.maximum(peaks,.000001)))
    require(abs(np.where(err>1e-4)[0][-1]/100+.01-116.07)<.02,'settling time')
    return draw('startup','A stable filter can take time to settle',
                'Each point is the largest error in one second against the final two-second cycle. Display floor is −120 dB.',
                'Start of interval (s)','Peak error (dB re 1 unit)',np.arange(151),curves,['Force FIR','Force IIR'],[0,25,50,75,100,125,150],[-120,-100,-80,-60,-40,-20,0,20])
