function [ binary ] = RGBTOBINARY( RGB)
g=rgb2gray(RGB);
binary=im2bw(g); % Convert grayscale image to binary image
end

