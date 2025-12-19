function [ NewImg ] = Myfilter(img, matrix)
[H, W, L] = size(img);
img = double(img);
NewImg = zeros(H, W, L);

[mR, mC] = size(matrix);
padR = floor(mR/2);
padC = floor(mC/2);

img = padarray(img, [padR, padC], 'replicate');

for level = 1:L
    for i = 1:H
        for j = 1:W
            region = img(i:i+mR-1, j:j+mC-1, level);
            NewImg(i,j,level) = sum(sum(region .* matrix));
        end
    end
end

NewImg = uint8(NewImg);
end
