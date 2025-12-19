function [NImg] = frequency_filter(img, D0, index, filterType)

img = double(img);

if ndims(img) == 3
    NImg = zeros(size(img));
    for c = 1:3
        NImg(:,:,c) = frequency_filter(img(:,:,c), D0, index, filterType);
    end
    return
end

[H, W] = size(img);

n = 2;
filter = zeros(H, W);

for j = 1:H
    for k = 1:W
        dis = sqrt((j - (H/2 + 1))^2 + (k - (W/2 + 1))^2);
        if index == 0
            if strcmp(filterType, 'ideal')
                if dis <= D0
                    filter(j,k) = 1;
                end
            elseif strcmp(filterType, 'butter')
                filter(j,k) = 1 / (1 + (dis / D0)^(2*n));
            elseif strcmp(filterType, 'gaussian')
                filter(j,k) = exp(-(dis^2) / (2 * (D0^2)));
            end
        else
            if strcmp(filterType, 'ideal')
                if dis > D0
                    filter(j,k) = 1;
                end
            elseif strcmp(filterType, 'butter')
                filter(j,k) = 1 / (1 + (D0 / dis)^(2*n));
            elseif strcmp(filterType, 'gaussian')
                filter(j,k) = 1 - exp(-(dis^2) / (2 * (D0^2)));
            end
        end
    end
end

F = fft2(img);
F = fftshift(F);
F_filtered = F .* filter;
F_filtered = ifftshift(F_filtered);
F_filtered = ifft2(F_filtered);
NImg = abs(F_filtered);
NImg = log(1 + NImg);
NImg = mat2gray(NImg);

end
