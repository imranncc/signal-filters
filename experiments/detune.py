"""Probe the actual notch skirt instead of assuming a fixed line tone."""
from matched import np, table, response, require

def check():
    f = np.array([48.,49.,49.5,50.,50.5,51.])
    gains = np.array([abs(response(table('eeg',k),f,200)) for k in ('fir','sos')])
    require(np.max(gains[:,1:4])<.00101,'missed stopband')
    require(np.min(gains[:,[0,-1]])>.88,'lost pass edge')
    require(np.all(gains[:,4]>10*gains[:,3]),'overstated rejection outside band')
    return gains.tolist()

if __name__=='__main__':
    print(check())
