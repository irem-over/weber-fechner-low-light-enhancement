[file_name, folder] = uigetfile( ...
    {'*.jpg;*.jpeg;*.png;*.bmp;*.tif;*.tiff', 'Image files'}, ...
    'Select a low-light image');

if isequal(file_name, 0)
    return;
end

input_image = im2double(imread(fullfile(folder, file_name)));

if size(input_image, 3) ~= 3
    error('Please select an RGB image.');
end

% Separate lightness from color.
lab_image = rgb2lab(input_image);
lightness = lab_image(:, :, 1) / 100;
max_lightness = max(lightness(:));

enhanced_image = input_image;

if max_lightness > 0
    % Estimate local illumination.
    illumination = imgaussfilt(lightness, 0.5, 'FilterSize', 15);

    % Adapt the correction to local and global lightness.
    mean_lightness = mean(lightness(:));
    k = max((lightness + mean_lightness + max_lightness) / 3, 0.5);
    transformed = exp(k .* log(illumination ./ max_lightness + 0.001));
    transformed = min(max(transformed, 0), 1);

    % Stretch contrast using the lower and upper 0.5% thresholds.
    values = sort(transformed(:));
    pixel_count = numel(values);

    a = values(1);
    b = values(end);
    c = values(max(1, ceil(0.005 * pixel_count)));
    d = values(max(1, ceil(0.995 * pixel_count)));

    enhanced_lightness = transformed;
    if d > c
        enhanced_lightness = a + (transformed - c) .* (b - a) / (d - c);
        enhanced_lightness = min(max(enhanced_lightness, a), b);
    end

    % Compensate for color saturation.
    ratio = enhanced_lightness ./ max(lightness, eps);
    enhanced_image = 0.5 * (ratio .* (input_image + lightness) ...
        + input_image - lightness);
    enhanced_image = min(max(enhanced_image, 0), 1);
end

figure('Name', 'Low-Light Image Enhancement');
subplot(1, 2, 1);
imshow(input_image);
title('Original Image');

subplot(1, 2, 2);
imshow(enhanced_image);
title('Enhanced Image');
