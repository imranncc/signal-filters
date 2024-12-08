from matched import np,require,table,signal
from frames import frames

def trials():
    fs = 200
    t = np.arange(40*fs)/fs
    line = np.where(t<20,50,51)
    phase = 2*np.pi*np.cumsum(line)/fs
    x = np.sin(2*np.pi*10*t)+.4*np.cos(phase)
    return x,signal.lfilter(table('eeg','fir'),1,x),signal.sosfilt(table('eeg','sos'),x)

def tracks():
    out = []
    for x in trials():
        t,f,a = frames(x,200)
        out.append(np.max(a[:,(f>=47)&(f<=54)],axis=1))
    return t,np.array(out)

def check():
    t,a = tracks()
    early,late = [(a[1:,mask]/a[0,mask]).mean(axis=1) for mask in
                  ((t>10)&(t<18),(t>30)&(t<38))]
    require(max(early)<.002 and min(late)>.88,'missed the change in line frequency')
    return [early.tolist(),late.tolist()]
