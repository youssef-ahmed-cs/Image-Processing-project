function out = adaptiveGaussianThreshold(I, windowSize, C, sigma)

I = double(I);
[H, W] = size(I);
out = zeros(H, W);

pad = floor(windowSize/2);
Ipad = padarray(I, [pad pad], 'symmetric');

[x, y] = meshgrid(-pad:pad, -pad:pad);
G = exp(-(x.^2 + y.^2) / (2*sigma^2));
G = G / sum(G(:));

for r = 1:H
    for c = 1:W
        region = Ipad(r:r+windowSize-1, c:c+windowSize-1);
        localMean = sum(sum(region .* G));
        out(r,c) = I(r,c) > (localMean - C);
    end
end

out = logical(out);
end
