function out = weighted(img, mh, mw)
[h, w, L] = size(img);
img = double(img);
out = zeros(h, w, L);

ph = floor(mh/2);
pw = floor(mw/2);
img = padarray(img, [ph, pw], 'replicate', 'both');

wMask = ones(mh, mw);
wMask = wMask / sum(wMask(:));

for level = 1:L
    for i = 1:h
        for j = 1:w
            subImg = img(i:i+mh-1, j:j+mw-1, level);
            out(i,j,level) = sum(sum(subImg .* wMask));
        end
    end
end

out = uint8(out);
end
