function r = loadDemo(draw)
levels = (0:5)';
trials = (-1).^(1:100)' * [1 2 3 5 5 6];
r = loadResponse(levels,trials);
if nargin==0 || draw
    figure('Name','Fictional load trials')
    plot(levels,r.magnitude,'ko',levels,r.heldOut,'-x')
    legend('Observed','Linear holdout','Quadratic holdout','Location','northwest')
    xlabel('Load level'), ylabel('Mean absolute amplitude (a.u.)')
end
end
