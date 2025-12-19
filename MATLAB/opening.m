function [fimg] = opening(img, SE)
eroded = erosion(img, SE);
fimg = dilation(eroded, SE);
end
