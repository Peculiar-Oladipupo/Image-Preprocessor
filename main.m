% IMAGE PROCESSING PROJECT
% Author: Peculiar Oladipupo

clc;
clear;
close all;

%% 1. Load Image
img = imread('peculiar.jpg');
figure, imshow(img);
title('Original Image');

%% 2. Convert to Grayscale
gray = rgb2gray(img);
figure, imshow(gray);
title('Grayscale Image');

%% 3. Resize Image
resized = imresize(gray, [100 100]);
figure, imshow(resized);
title('Resized Image');

%% 4. Crop Region of Interest
figure, imshow(resized);
title('Select Region to Crop');
cropped = imcrop(resized);
figure, imshow(cropped);
title('Cropped Image');

%% 5. Enhance Contrast
enhanced = histeq(cropped);
figure, imshow(enhanced);
title('Enhanced Image');

%% 6. Save Pixel Values to Excel
xlswrite('cropped_values.xlsx', cropped);
xlswrite('enhanced_values.xlsx', enhanced);

%% 7. Save as MAT file
save('image_data.mat', 'cropped', 'enhanced');

%% 8. Plot Graph
[row, col] = size(enhanced);
x = 1:row;
y = enhanced(:,1);

figure;
plot(x, y);
xlabel('X-axis');
ylabel('Pixel Intensity');
title('Pixel Intensity Graph');