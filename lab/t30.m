function t30
[b,s] = readDesign('pair');
r = pairCase;
[f,y] = chunkReplay(b,s,r.raw,[1 799 2 801 28397]);
assert(max(abs(f-r.fir),[],'all')<1e-10 && max(abs(y-r.iir),[],'all')<1e-9)
reset = cascade(s,r.raw(803:end,:));
assert(max(abs(reset-y(803:end,:)),[],'all')>.01)
end
