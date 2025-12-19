function newImg = HarmonicFilter(img, filtersize)

img = double(img);     % VERY IMPORTANT
[H , W] = size(img);

newImg = zeros(H, W);
start = (filtersize-1)/2;

padded = padarray(img, [start start], 'replicate');

for i = 1+start : H+start
    for j = 1+start : W+start
        
        region = padded(i-start:i+start, j-start:j+start);
        
        % Harmonic mean filter formula
        newImg(i-start , j-start) = (filtersize*filtersize) / sum(1./region(:));
    end
end

newImg = uint8(newImg);     % FIXED OUTPUT
end
