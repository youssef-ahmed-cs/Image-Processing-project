function [ newimage ] = ApplyFilter(img, filtername, option)

blur1 = (1/9) * [1 1 1;
                 1 1 1;
                 1 1 1];

blur2 = (1/16) * [1 2 1;
                  2 4 2;
                  1 2 1];

blur3 = (1/10) * [1 1 1;
                  1 2 1;
                  1 1 1];

sharpe1 = [ 0 -1  0;
           -1  5 -1;
            0 -1  0];

sharpe2 = [-1 -1 -1;
           -1  9 -1;
           -1 -1 -1];
        
sharpe3 = [-1 -1 -1;
           -1 10 -1;
           -1 -1 -1];

sobel_x = [-1  0  1;
           -2  0  2;
           -1  0  1];

sobel_y = [-1 -2 -1;
            0  0  0;
            1  2  1];

roberts_x = [ 1  0;
              0 -1];

roberts_y = [ 0  1;
             -1  0];

if strcmp(filtername,'blur')
    if option == 1
        newimage = Myfilter(img, blur1);
    elseif option == 2
        newimage = Myfilter(img, blur2);
    elseif option == 3
        newimage = Myfilter(img, blur3);
    end

elseif strcmp(filtername,'edge')
    if option == 1
        newimage = Myfilter(img, sobel_x);
    elseif option == 2
        newimage = Myfilter(img, sobel_y);
    elseif option == 3
        img1 = Myfilter(img, roberts_x);
        img2 = Myfilter(img, roberts_y);
        newimage = sqrt(double(img1).^2 + double(img2).^2);
    end

elseif strcmp(filtername,'sharpe')
    if option == 1
        newimage = Myfilter(img, sharpe1);
    elseif option == 2
        newimage = Myfilter(img, sharpe2);
    elseif option == 3
        newimage = Myfilter(img, sharpe3);
    end
end

end
