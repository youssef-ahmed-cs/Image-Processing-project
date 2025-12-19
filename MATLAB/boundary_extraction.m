function [fimg] = boundary_extraction(img, SE)
eroded = erosion(img, SE);
fimg = img - eroded;
end
