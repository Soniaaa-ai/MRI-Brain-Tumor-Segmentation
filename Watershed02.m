clc;
clear
% Load the image and create a grey scale copy
cells_img = imread('61.png');
% gray_cells_img = uint8(rgb2gray(cells_img));
gray_cells_img=cells_img;
figure;
imshow(gray_cells_img)
title('Original Image')
% Enhance the contrast of the image
img_imadjust = imadjust(gray_cells_img);
figure;
imshow(img_imadjust)
title('Enhanced Image')
% Apply Opening by reconstruction
se = strel('disk', 15);
img_erode = imerode(img_imadjust,se);
figure;
imshow(img_erode)
title('Erode Image')

img_open_reconstruct = imreconstruct(img_erode,img_imadjust);
figure;
imshow(img_open_reconstruct)
title('Reconstruct Image')
% Apply Closing by reconstruction
img_dilate = imdilate(img_open_reconstruct,se);
figure;
imshow(img_dilate)
title('Dilated Image')
img_close_reconstruct = imreconstruct(imcomplement(img_dilate),imcomplement(img_open_reconstruct));
img_close_reconstruct = imcomplement(img_close_reconstruct);
figure;
imshow(img_close_reconstruct)
title('imcomplement Image')
% Transform the background into a binary image
bg_regions_binary = imbinarize(img_open_reconstruct);
figure;
imshow(bg_regions_binary)
title('Binary Image')
% Determine the Regional maximum
regional_max = imregionalmax(img_close_reconstruct);
figure;
imshow(regional_max)
title('Reginal Max Image')
% Compute the gradient of the image 
gradient = imgradient(img_imadjust);
figure;
imagesc(gradient)
title('gradient Image')
% Distance transform 
dist_transform = bwdist(bg_regions_binary);
labels = watershed(dist_transform);

ridge_lines = labels == 0;

% Compute Watershed based segmentation
lines_complement = imimposemin(gradient, ridge_lines | regional_max);
final_labels = watershed(lines_complement);

% Create labels
colour_labels = label2rgb(final_labels,'jet','k','shuffle');

% Superimpose the segmentation on the image
figure
imshow(img_imadjust)
hold on
overlayed_image = imshow(colour_labels);
overlayed_image.AlphaData = 0.4;
title('Visualise segmentation');
pause(1);
[x1,y1]=ginput(1);
final_output1=final_labels==final_labels(round(y1),round(x1));
%% validation
load bw1.mat
load bw2.mat
load bw4.mat
class=categorical({'No-Tomur';'Tomur'});

C2 = confusionmat(reshape(bw2,size(bw2,1)*size(bw2,2),1),reshape(final_output1,size(final_output1,1)*size(final_output1,2),1));

figure;
cm2 = confusionchart(C2,class);
cm2.NormalizedValues;
cm2.Title = 'Watershed Clustering Confusion matrix';
cm2.RowSummary = 'row-normalized';
cm2.ColumnSummary = 'column-normalized';
% figure;
% cm1 = confusionchart(reshape(bw4,size(bw4,1)*size(bw4,2),1),reshape(final_output1,size(final_output1,1)*size(final_output1,2),1));
% cm1.NormalizedValues;
% cm1.Title = 'Watershed Clustering Confusion matrix';
% cm1.RowSummary = 'row-normalized';
% cm1.ColumnSummary = 'column-normalized';
