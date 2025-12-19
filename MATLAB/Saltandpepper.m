function [ img ] = Saltandpepper( img,ps,pp )
[h, w ]=size(img);
num_of_salt=round(ps*h*w);
num_of_peppers=round(pp*h*w);
for i=1:num_of_salt
    row=ceil(rand(1,1)*h);
    column=ceil(rand(1,1)*w);
    img(row,column)=255;
end

for i=1:num_of_peppers
    row=ceil(rand(1,1)*h);
    column=ceil(rand(1,1)*w);
    img(row,column)=0;
end
end

