from matched import require
from moving import tracks
from chart import draw

def figure():
    t,a = tracks()
    use = (t>=16)&(t<=26)
    require(use.sum()>60,'insufficient frames')
    return draw('drift','A line shifts from 50 to 51 Hz at 20 seconds',
                'The largest spectral amplitude from 47 to 54 Hz rises first in the IIR output. Each frame spans 0.64 seconds.',
                'Frame center (s)','Amplitude',t[use],a[1:,use],['FIR','IIR'],[16,18,20,22,24,26],[0,.1,.2,.3,.4,.5,.6])
