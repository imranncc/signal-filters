function checkPropertyDemo
a = propertyDemo;
assert(isequal(a.Properties.RowNames,{'gain';'offset';'square';'delay';'preview';'alternating'}))
assert(isequal(a{:,:},logical([0 0 0 0;0 0 1 0;0 0 1 0;0 1 0 0;1 1 0 0;0 0 0 1])))
disp(a)
end
