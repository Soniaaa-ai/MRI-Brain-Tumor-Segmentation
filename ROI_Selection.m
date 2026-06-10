clc;
clear;
%%
I1=imread('11.png');
I3=imread('77.png');
I4=imread('161.png');
%%
figure;
imshow(I1)
title('original image1')
% h1 = drawpolygon('FaceAlpha',0);
roi1 = drawpolygon(gca);
bw1 = roi1.createMask;
save bw1.mat



figure;
imshow(I3)
title('original image3')
roi3 = drawpolygon(gca);
bw3 = roi3.createMask;
save bw3.mat


figure;
imshow(I4)
title('original image4')
roi4 = drawpolygon(gca);
bw4 = roi4.createMask;
save bw4.mat