from moving import tracks
from matched import np,require

def crossing(t,x,threshold,after):
    ids = np.flatnonzero((t>=after)&(x>=threshold))
    return None if not ids.size else float(t[ids[0]])

def last_sample(center, n=128, fs=200):
    """Time when every sample of the frame that produced center is available."""
    return center + (n - 1) / (2 * fs)

def check():
    t,a = tracks()
    hits = [crossing(t,y,.2,19) for y in a[1:]]
    require(all(v is not None for v in hits) and hits[0]>hits[1],'unexpected order')
    np.testing.assert_allclose(hits,[21.7575,20.7975],atol=1e-10)
    require(crossing(t,a[1],2,19) is None,'false detection')
    detections = [last_sample(h) for h in hits]
    np.testing.assert_allclose(detections,[h+0.3175 for h in hits],atol=1e-12)
    return {'centers': hits, 'detections': detections}
