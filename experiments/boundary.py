from matched import table,response,np,require
from chart import draw

def figure():
    x = np.linspace(0,1,501)
    y = [abs(response(table('flow',k),x)) for k in ('fir','sos')]
    require(y[0][250]>.99 and y[1][250]<.001,'lower pass edges')
    return draw('boundary','Two lower edges in the velocity experiment',
                'At 0.5 Hz the FIR already passes the probe. The IIR reaches its specified passband at 0.7 Hz.',
                'Frequency (Hz)','Amplitude ratio',x,y,['FIR','IIR'],[0,.1,.2,.3,.4,.5,.6,.7,.8,.9,1],[0,.25,.5,.75,1,1.25])
