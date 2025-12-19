function [ RGB] = DarknessBrightness( RGB,option,num)
[H , W  ,L]=size(RGB);
RGB=double(RGB);
for i=1:H
    for j=1:W
       for k=1:L
           if option == '-' % reduce brightness 
               RGB(i,j,k)=RGB(i,j,k)-num;
           end
           if option == '/' % reduce brightness   
               RGB(i,j,k)=RGB(i,j,k)/num;
           end
           if option == '+' % increase brightness
               RGB(i,j,k)=RGB(i,j,k)+num;
           end
           if option == '*' % increase brightness scaleing
               RGB(i,j,k)=RGB(i,j,k)*num;
           end
       end
    end
end
RGB=uint8(RGB);
end


% imshow(DarknessBrightness(imread( 'peppers.png'),'+',20));
% imshow(DarknessBrightness(imread( 'peppers.png'),'*',20));
% imshow(DarknessBrightness(imread( 'peppers.png'),'-',100));
% imshow(DarknessBrightness(imread( 'peppers.png'),'/',100));
% imshow(DarknessBrightness(imread( 'pout.tif'),'/',20));
