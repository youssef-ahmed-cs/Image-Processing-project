function [ fimg ] = erosion( img,SE )
[H,W]=size(img);
[SE_H,SE_W]=size(SE);
pad_H=floor(SE_H/2);
pad_W=floor(SE_W/2);
imgP=padarray(img,[pad_H,pad_W],0,'both');
fimg=false(H,W);
sub_img=zeros(SE_H,SE_W);
for i=1:H
    for j=1:W
        for x=1:SE_H
            for y=1:SE_W
                sub_img(x,y)=imgP(i+x-1,j+y-1);
            end
        end
        
        sub_img_interact=sub_img&SE;
        if all(sub_img_interact(:) ==SE(:))
            fimg(i,j)=true;
        else
            fimg(i,j)=false;
        end
    end
end

end
%img = imread('cameraman.tif');   % any grayscale image
%img = im2bw(img);
%SE = ones(7,7);
%eroded_img = erosion(img, SE);
%subplot(1,3,1), imshow(img), title('Original Binary Image');
%subplot(1,3,2), imshow(SE), title('Structuring Element');
%subplot(1,3,3), imshow(eroded_img), title('Eroded Image');

