function t35
a = labReport;
assert(a.flow(1)==1501 && a.force(2)==24 && a.eeg(3)>a.force(3))
assert(a.earlyLate(1,2)>a.earlyLate(2,2))
disp(jsonencode(a))
end
