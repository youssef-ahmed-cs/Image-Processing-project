function s = InvLog(img, c)
    img = im2double(img);
    
    s = power(2.0, img/c) - 1;
    s = im2uint8(s);
end

% im = imread('pout.tif');
% 
% figure, imshow(im);
% figure, imshow(InvLog(im, 1));