function [ new_Img ] = gussian_noise( img,mu,sigma,A )
[h, w ]=size(img);

for i=1:255
    num_of_pixel=( A * exp( -((i - mu)^2) / (2 * sigma^2) ) );
    for x=1:num_of_pixel
        row=ceil(rand(1,1)*h);
        column=ceil(rand(1,1)*w);
        img(row,column)=i+img(row,column);
    end
end
new_Img=Contrast( img,0,255);

end

