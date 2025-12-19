function [ newImg ] = GeometricFilter( img,filtersize )
[H , W] = size(img);
newImg = zeros(H, W);
start=(filtersize-1)/2;
img = padarray(img, [start start], 'replicate');

for i = 1+start:H+start
    for j = 1+start:W+start
        filter = img(i-start:i+start, j-start:j+start);
        newImg(i-start, j-start) = prod(filter(:)).^(1/(filtersize*filtersize));
    end
end
end

