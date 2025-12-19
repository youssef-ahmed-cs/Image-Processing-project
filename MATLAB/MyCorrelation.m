function NewImg = MyCorrelation(img)
kernel = [1 0 -1; 1 0 -1; 1 0 -1];
    [H, W, L] = size(img);
    img = double(img);
    NewImg = zeros(H, W, L);

    [kR, kC] = size(kernel);
    padR = floor(kR/2);
    padC = floor(kC/2);

    img = padarray(img, [padR, padC], 'replicate');

    for level = 1:L
        for i = 1:H
            for j = 1:W
                region = img(i:i+kR-1, j:j+kC-1, level);
                NewImg(i,j,level) = sum(sum(region .* kernel));
            end
        end
    end

    NewImg = uint8(NewImg);
end
