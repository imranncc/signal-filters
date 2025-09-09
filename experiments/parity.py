"""Cross-check numeric MATLAB output from reviewSignals without running MATLAB."""
import json
import sys
from matched import table, signal, np, response, require

def expected():
    rows,edges = [],[]
    for name,fs,keep,stop,edge in [('eeg',200,10,49.5,50),('pair',500,12,50,None),
                                   ('flow',100,2,.1,.6),('force',100,1.5,16,.6)]:
        b,s = (table(name,k) for k in ('fir','sos'))
        h = np.abs([response(c,np.array([keep,stop]),fs) for c in (b,s)])
        row = [*h[:,0],*h[:,1],(len(b)-1)/(2*fs)]
        rows.extend([row]*(2 if name=='pair' else 1))
        if edge:
            edges.append([edge,*[abs(response(c,np.array([edge]),fs)[0]) for c in (b,s)]])
    return np.array(rows),np.array(edges)

def verify(report):
    gains,edges = expected()
    for field,values in [('gains',gains),('edges',edges)]:
        actual = np.asarray(report[field])
        require(actual.shape==values.shape and np.isfinite(actual).all(),field)
        np.testing.assert_allclose(actual,values,atol=1e-7,rtol=1e-7)
    require(abs(report['settledSeconds']-116.07)<.02,'settling')
    bad = np.array(report['edges'])
    bad[[1,2]] = bad[[2,1]]
    try:
        np.testing.assert_allclose(bad,edges,atol=1e-7,rtol=1e-7)
    except AssertionError:
        return 'Five channel rows and three edge rows agree. Swapped edge rows rejected.'
    raise ValueError('Row swap escaped comparison')

if __name__=='__main__':
    with open(sys.argv[1]) as stream:
        print(verify(json.load(stream)))
