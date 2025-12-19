function [ result] = HistiogramEquation(img)
    [H, W, L] = size(img);
    figure;

    if L == 1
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

        p = counts / (H * W);
        cdf = zeros(256, 1);

        for i = 1:256
            cdf(i) = p(i);
            if i ~= 1
                cdf(i) = cdf(i) + cdf(i - 1);
            end
        end

        s = round(255 * cdf);

        result = zeros(H, W);
        for i = 1:H
            for j = 1:W
                result(i, j) = s(img(i, j, k) + 1);
            end
        end

        result = uint8(result);

        subplot(L, 1, k);
        bar(0:255, counts, colors{k});
        title(['Histogram of ', upper(colors{k}), ' Channel']);
        xlabel('Intensity Value');
        ylabel('Pixel Count');
    end
end
% HistiogramEquation(imread('peppers.png'))
% HistiogramEquation(imread('pout.tif'))
