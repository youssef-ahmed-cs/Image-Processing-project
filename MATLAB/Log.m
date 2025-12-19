% uses to enhance the dark regions of an image 
function s = Log(img, c)
    img = im2double(img); % Convert image to double precision in the range [0, 1]
    
    s = c * log2(1 + img);
    s = im2uint8(s);
end

% im = imread('pout.tif');
% 
% figure, imshow(im);
% figure, imshow(Log(im, 1));