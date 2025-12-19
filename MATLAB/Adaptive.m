function newImg = Adaptive(img, Smax, filtersize)

img = double(img);             
[H , W] = size(img);
pad = (Smax-1)/2;

padded = padarray(img, [pad pad], 'replicate');

newImg = zeros(H, W);

for i = 1:H
    for j = 1:W
        newImg(i,j) = adaptivePixel(padded, i+pad, j+pad, filtersize, Smax);
    end
end

newImg = uint8(newImg);         
end


function pixel = adaptivePixel(img, i, j, filtersize, Smax)

start = (filtersize - 1)/2;

window = img(i-start:i+start, j-start:j+start);

Zmax = max(window(:));
Zmin = min(window(:));
Zmed = median(window(:));

A1 = Zmed - Zmin;
A2 = Zmed - Zmax;

if A1 > 0 && A2 < 0
    B1 = img(i,j) - Zmin;
    B2 = img(i,j) - Zmax;

    if B1 > 0 && B2 < 0
        pixel = img(i,j);
    else
        pixel = Zmed;
    end

else
    filtersize = filtersize + 2;

    if filtersize <= Smax
        pixel = adaptivePixel(img, i, j, filtersize, Smax);
    else
        pixel = Zmed;
    end
end
end
