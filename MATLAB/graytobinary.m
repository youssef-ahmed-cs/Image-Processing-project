function [ binary ] = graytobinary( gray, threshold )
    [H, W]=size(gray);  % Get the size of the grayscale image
    binary=zeros(H , W); % Initialize the binary image
    for i=1:H
        for j=1:W
            if gray(i,j)>=threshold
                binary(i,j)=1; % Set pixel to white
            else
                binary(i,j)=0; % Set pixel to black 
            end
        end
    end
    binary=logical(binary); % Convert to logical format
end

% im = imshow('pout.tif');
