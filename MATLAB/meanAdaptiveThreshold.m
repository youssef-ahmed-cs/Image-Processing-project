function out = meanAdaptiveThreshold(I, windowSize, C)

I = double(I);
[H, W] = size(I);
out = zeros(H, W);

pad = floor(windowSize/2);
Ipad = padarray(I, [pad pad], 'symmetric');

for r = 1:H
    for c = 1:W
        region = Ipad(r:r+windowSize-1, c:c+windowSize-1);
        T = mean(region(:)) - C;
        out(r,c) = I(r,c) > T;
    end
end

out = logical(out);
end
