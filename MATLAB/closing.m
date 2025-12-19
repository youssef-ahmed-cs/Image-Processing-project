function [fimg] = closing(img, SE)
dilated = dilation(img, SE);
fimg = erosion(dilated, SE);
end
