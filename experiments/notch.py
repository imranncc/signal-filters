from matched import table,response,np,require
from chart import draw

def figure():
    x = np.linspace(47,52,501)
    y = [20*np.log10(np.maximum(1e-5,abs(response(table('eeg',k),x,200)))) for k in ('fir','sos')]
    require(max(v[300] for v in y)<-59 and min(v[350] for v in y)>-21,'skirt')
    return draw('notch','Half a hertz changes the result',
                'The stopband ends at 50 Hz. Both filters pass more interference at 50.5 Hz. Values below −100 dB are clipped.',
                'Frequency (Hz)','Gain (dB)',x,y,['FIR','IIR'],[47,48,49,50,51,52],[-100,-80,-60,-40,-20,0,10])
