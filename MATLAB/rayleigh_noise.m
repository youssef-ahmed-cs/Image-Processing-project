function out = rayleigh_noise(img, a, b)
img = double(img);
[h, w, L] = size(img);
out = zeros(h, w, L);

for level = 1:L
    % Rayleigh noise formula: x = a + sqrt(-2*b^2*log(1-r))
    r = rand(h, w);
    noise = a + sqrt(-2 * (b^2) * log(1 - r));
    out(:,:,level) = img(:,:,level) + noise;
end

out = uint8(mat2gray(out) * 255); % Normalize to 0-255
end
