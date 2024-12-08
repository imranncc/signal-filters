"""Run from the repository root with python3 -B experiments/audit.py."""
import importlib
import json
from matched import require

tests = ['matched','delay','precision','paths','detune','latency']
plots = ['notch','boundary','phaseplot','startup_plot','padding']

def audit():
    for module in tests:
        print(module,json.dumps(importlib.import_module(module).check(),allow_nan=False))
    for module in plots:
        path,data = importlib.import_module(module).figure()
        require(path.read_bytes()==data.encode(),f'Changed plot {path.name}')
        print('verified',path.name)

if __name__=='__main__':
    audit()
