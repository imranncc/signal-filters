"""Check stored coefficients independently of MATLAB's time-domain tests."""
from rebuild import cases, design, np, signal, Path

if not __debug__:
    raise SystemExit('designs/verify.py requires assertions enabled; run without -O')

root = Path(__file__).resolve().parents[1] / 'tables'
for name, fs, notch, fir, iir, taps in cases:
    expected = design(fs, notch, fir, iir, taps)
    for j, (kind, edges) in enumerate([('fir', fir), ('sos', iir)]):
        values = np.loadtxt(root / f'{name}_{kind}.txt')
        np.testing.assert_allclose(values, expected[j], rtol=1e-8, atol=1e-11)
        hz = np.unique(np.r_[np.linspace(0, fs/2, 65537), edges])
        if j:
            assert max(abs(signal.sos2zpk(values)[1])) < 1
            _, h = signal.freqz_sos(values, worN=hz, fs=fs)
        else:
            _, h = signal.freqz(values, worN=hz, fs=fs)
        limits = [.5,60,1] if notch else [60,1,60 if j else 80]
        result = []
        for lo, hi, keep, limit in zip([0,*edges[1::2]], [*edges[::2],fs/2],
                                       [notch,not notch,notch], limits):
            band = abs(h[(hz>=lo) & (hz<=hi)])
            db = 20*np.log10(np.maximum(band,1e-16))
            worst = max(abs(db)) if keep else max(db)
            assert worst <= (limit if keep else -limit)+1e-6, (name,kind,worst)
            result.append(round(float(worst),4))
        print(name,kind,'worst dB',result)
