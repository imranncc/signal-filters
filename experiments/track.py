"""Run the nonstationary signal demonstration and check the figure."""
import frames,centering,moving,transient,driftplot
from matched import require
for module in [frames,centering,moving,transient]:
    print(module.__name__,module.check())
path,data = driftplot.figure()
require(path.read_bytes()==data.encode(),'drift plot changed')
print('verified',path.name)
