function [] = Histogram(img)
    [H, W, L] = size(img);
    figure;
        if L==1
            colors = {'k'};
        else
            colors = {'r', 'g', 'b'};
        end
        for k = 1:L
            counts = zeros(256, 1);
            for i = 1:H
                for j = 1:W
                    counts(img(i, j, k) + 1) = counts(img(i, j, k) + 1) + 1;
                end
            end
            subplot(L,1,k);
            bar(0:255, counts, colors{k});
            title(['Histogram of ', upper(colors{k}), ' Channel']);
            xlabel('Intensity Value');
            ylabel('Pixel Count');
        end
end

% Histogram( imread('pout.tif'));
% Histogram( imread('peppers.png'));
