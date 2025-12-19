function out = uniform_noise(img, a, b, perc)

img = double(img);
[h, w, L] = size(img);
out = img;

numPixels = round(h * w * perc / 100);

for level = 1:L
    channel = img(:,:,level);

    idx = randperm(h * w, numPixels);
    idx = idx(:);                         % force column

    noise = a + (b - a) * rand(numPixels, 1);

    channel(idx) = channel(idx) + noise; % now sizes match
    out(:,:,level) = channel;
end

out = uint8(min(max(out, 0), 255));      % correct normalization
end
