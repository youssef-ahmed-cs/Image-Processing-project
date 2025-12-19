function [ img ] = Contrast( img,newMin,newMax)
[H , W  ,L]=size(img);
oldMin=min(img(:));
oldMax=max(img(:));
img=double(img);
for i=1:H
    for j=1:W
        for k=1:L
            img(i,j,k)=((((img(i,j,k)-oldMin)/(oldMax-oldMin))*(newMax-newMin))+newMin);
        end
    end
end
img=uint8(img);   
end

% imshow(Contrast(imread('peppers.png'),50,100));

