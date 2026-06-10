clc;
clear;
%%
I1=imread('11.png');
I2=imread('61.png');
I4=imread('161.png');
%%
figure;
imshow(I1)
title('original image1')

figure;
imshow(I2)
title('original image2')


figure;
imshow(I4)
title('original image4')

%% Otso
thresh1 = multithresh(I1,2);
thresh2 = multithresh(I2,2);
thresh4 = multithresh(I4,2);

seg_I1 = imquantize(I1,thresh1);
seg_I2 = imquantize(I2,thresh2);
seg_I4 = imquantize(I4,thresh4);

RGB1 = label2rgb(seg_I1); 	 
figure;
imshow(RGB1)
axis off
title('RGB Segmented Image1')
[x1,y1]=ginput(1);


RGB2 = label2rgb(seg_I2); 	 
figure;
imshow(RGB2)
axis off
title('RGB Segmented Image2')
[x2,y2]=ginput(1);

RGB4 = label2rgb(seg_I4); 	 
figure;
imshow(RGB4)
axis off
title('RGB Segmented Image4')
[x4,y4]=ginput(1);


%%
BW1=seg_I1==seg_I1(round(y1),round(x1));
BW2=seg_I2==seg_I2(round(y2),round(x2));
BW4=seg_I4==seg_I4(round(y4),round(x4));
figure;
imshow(BW1)
title("Binary Image1")
figure;
imshow(BW2)
title("Binary Image2")
figure;
imshow(BW4)
title("Binary Image4")

%%
S1 = bwlabel(BW1);
S2 = bwlabel(BW2);
S4 = bwlabel(BW4);

figure;
imagesc(S1)
title("Connect Image1")
figure;
imagesc(S2)
title("Connect Image2")
figure;
imagesc(S4)
title("Connect Image4")
%%
stats1 = regionprops('table',BW1,'Area','Circularity');
mat1=table2array(stats1);
output1=find(mat1(:,1)>300);
output2=find(mat1(:,2)>0.5);
val1=intersect(output1,output2);
final_output1=S1==val1;
figure;
imshow(final_output1)
title('Final Tumor1')

stats2 = regionprops('table',BW2,'Area','Circularity');
mat2=table2array(stats2);
output3=find(mat2(:,1)>300);
output4=find(mat2(:,2)>0.5);
val2=intersect(output3,output4);
final_output2=S2==val2;
figure;
imshow(final_output2)
title('Final Tumor2')


stats4 = regionprops('table',BW4,'Area','Circularity');
mat4=table2array(stats4);
output7=find(mat4(:,1)>300);
output8=find(mat4(:,2)>0.5);
val4=intersect(output7,output8);
final_output4=S4==val4;
figure;
imshow(final_output4)
title('Final Tumor4')
%% validation
load bw1.mat
load bw2.mat
load bw4.mat
class=categorical({'No-Tomur';'Tomur'});
C1 = confusionmat(reshape(bw1,size(bw1,1)*size(bw1,2),1),reshape(final_output1,size(final_output1,1)*size(final_output1,2),1));

figure;
cm1 = confusionchart(C1,class);
cm1.NormalizedValues;
cm1.Title = 'Otsu Clustering Confusion matrix';
cm1.RowSummary = 'row-normalized';
cm1.ColumnSummary = 'column-normalized';
% cm1.ClassLabels=class;

C2 = confusionmat(reshape(bw2,size(bw2,1)*size(bw2,2),1),reshape(final_output2,size(final_output2,1)*size(final_output2,2),1));

figure;
cm2 = confusionchart(C2,class);
cm2.NormalizedValues;
cm2.Title = 'Otsu Clustering Confusion matrix';
cm2.RowSummary = 'row-normalized';
cm2.ColumnSummary = 'column-normalized';
C3 = confusionmat(reshape(bw4,size(bw1,1)*size(bw1,2),1),reshape(final_output4,size(final_output4,1)*size(final_output4,2),1));

figure;
cm4 = confusionchart(C3,class);
cm4.NormalizedValues;
cm4.Title = 'Otsu Clustering Confusion matrix';
cm4.RowSummary = 'row-normalized';
cm4.ColumnSummary = 'column-normalized';

% figure;
% cm1 = confusionchart(reshape(bw1,size(bw1,1)*size(bw1,2),1),reshape(final_output1,size(final_output1,1)*size(final_output1,2),1));
% cm1.NormalizedValues;
% cm1.Title = 'Kmeans Clustering Confusion matrix';
% cm1.RowSummary = 'row-normalized';
% cm1.ColumnSummary = 'column-normalized';
% 
% figure;
% cm2 = confusionchart(reshape(bw2,size(bw2,1)*size(bw2,2),1),reshape(final_output2,size(final_output2,1)*size(final_output2,2),1));
% cm2.NormalizedValues;
% cm2.Title = 'Kmeans Clustering Confusion matrix';
% cm2.RowSummary = 'row-normalized';
% cm2.ColumnSummary = 'column-normalized';
% 
% figure;
% cm4 = confusionchart(reshape(bw4,size(bw1,1)*size(bw1,2),1),reshape(final_output4,size(final_output4,1)*size(final_output4,2),1));
% cm4.NormalizedValues;
% cm4.Title = 'Kmeans Clustering Confusion matrix';
% cm4.RowSummary = 'row-normalized';
% cm4.ColumnSummary = 'column-normalized';


