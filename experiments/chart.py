"""Compact static figures with a shared linear scale and accessible text."""
from xml.sax.saxutils import escape
from xml.etree import ElementTree
from matched import ROOT, np, require

def draw(name,title,caption,xlabel,ylabel,x,ys,labels,xticks,yticks):
    colors = ['#086e75','#b94826']
    a,b = xticks[0],xticks[-1]
    c,d = yticks[0],yticks[-1]
    def X(value):
        return 100+804*(value-a)/(b-a)
    def Y(value):
        return 375-235*(value-c)/(d-c)
    lines = ['<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 450" role="img">',
             f'<title>{escape(title)}</title><desc>{escape(caption)}</desc>',
             '<rect width="960" height="450" fill="#fafaf7"/>',
             '<g font-family="Helvetica,Arial,sans-serif" fill="#18314a">']
    def text(x,y,s,size=15,anchor='start',weight=400,color='#18314a'):
        lines.append(f'<text x="{x:.2f}" y="{y:.2f}" text-anchor="{anchor}" font-size="{size}" font-weight="{weight}" fill="{color}">{escape(str(s))}</text>')
    text(36,43,title,28,weight=700)
    text(36,73,caption,17)
    text(36,114,ylabel,15,weight=700)
    for t in yticks:
        lines.append(f'<path d="M100 {Y(t):.2f}h804" stroke="#cfd8da"/>')
        text(86,Y(t)+5,t,14,'end')
    for t in xticks:
        text(X(t),400,t,14,'middle')
    text(502,431,xlabel,16,'middle',600)
    require(len(ys)==len(labels)==2 and np.all(np.diff(x)>0),'series')
    for j,(y,label) in enumerate(zip(ys,labels)):
        require(len(y)==len(x) and min(x)>=a and max(x)<=b and np.isfinite(y).all()
                and min(y)>=c-1e-8 and max(y)<=d+1e-8,'axis or nonfinite data')
        points = ' '.join(f'{X(i):.2f},{Y(v):.2f}' for i,v in zip(x,y))
        dash = ' stroke-dasharray="7 4"' if j else ''
        lines.append(f'<polyline points="{points}" fill="none" stroke="{colors[j]}" stroke-width="2.7"{dash}/>')
        left = 458+j*240
        lines.append(f'<path d="M{left} 109h31" stroke="{colors[j]}" stroke-width="3"{dash}/>')
        text(left+40,114,label,15,weight=700,color=colors[j])
    data = '\n'.join(lines+['</g></svg>',''])
    parsed = ElementTree.fromstring(data)
    require(len(parsed.findall('./{*}g/{*}polyline'))==2,'missing curve')
    path = ROOT/'figures'/(name+'.svg')
    return path,data
