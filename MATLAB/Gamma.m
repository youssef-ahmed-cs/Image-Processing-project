% uses to perform gamma correction on an image to adjust its brightness
function [ s ] = Gamma( img,c,y )
    img = im2double(img);  % Convert image to double precision in the range [0, 1]

    s = c * power(img, y); % Apply the gamma correction formula = c * (I ^ y)
    s = im2uint8(s); % Convert the result back to uint8 format

end

% im = imread('pout.tif');
% 
% figure, imshow(im);
% figure, imshow(Gamma(im, 1, 2));
% figure, imshow(Gamma(im, 1, 0.5));