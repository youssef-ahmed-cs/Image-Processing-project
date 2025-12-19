function [ gray] = RGBTOGRAY( RGB,option )
[H, W, L]=size(RGB);  % Get the size of the RGB image
gray=zeros(H , W); % Initialize the grayscale image
gray=double(gray); % Convert to double for calculations
for i=1:H
    for j=1:W
       if option==1
           gray(i,j)=(RGB(i,j,1)+RGB(i,j,2)+RGB(i,j,3))/3; % Average method
       end
       if option==2
           gray(i,j)=RGB(i,j,1)*0.4+RGB(i,j,2)*0.4+RGB(i,j,3)*0.2; % Weighted method
       end
       if option==3 
           gray(i,j)=RGB(i,j,1); % Red channel
       end
       if option==4
           gray(i,j)=RGB(i,j,2); % Green channel
       end
       if option==5
           gray(i,j)=RGB(i,j,3); % Blue channel
       end
    end
    
end
gray=uint8(gray);
end

