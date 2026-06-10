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
%%
global sds;

I1=im2double(I1);
[row,col]=size(I1);
cluster=3;

L= row*col;
rns=(10/100)*L; 
rp=randperm(L);
sds=I1(rp(1:rns));

options=gaoptimset('PopulationSize',20,'PopulationType','doubleVector', ... 
                   'CrossoverFraction',0.7, 'Generations',100,'EliteCount',2, ...
                   'SelectionFcn', @selectionroulette,'CrossoverFcn',@crossoverarithmetic,...
                   'MutationFcn',@mutationadaptfeasible,'PlotFcns',@gaplotbestf) ;

               
% lower bound limit               
lb=zeros(cluster,1);
% upper bound limit
ub=ones(cluster,1);

[gics,gfv,exf] =ga(@objfunc,cluster,[],[],[],[],lb,ub,[],options);

[idx1,cs,egr]=kmeanseg(I1,gics);
B1 = labeloverlay(I1,idx1);
gsim1=reshape(B1,row,col,3);

figure;
imshow(gsim1);
title('GA-Kmeans Image1');
[x1,y1]=ginput(1);

global sds;

I2=im2double(I2);
[row,col]=size(I2);
cluster=3;

L= row*col;
rns=(10/100)*L; 
rp=randperm(L);
sds=I2(rp(1:rns));

options=gaoptimset('PopulationSize',20,'PopulationType','doubleVector', ... 
                   'CrossoverFraction',0.7, 'Generations',100,'EliteCount',2, ...
                   'SelectionFcn', @selectionroulette,'CrossoverFcn',@crossoverarithmetic,...
                   'MutationFcn',@mutationadaptfeasible,'PlotFcns',@gaplotbestf) ;

               
% lower bound limit               
lb=zeros(cluster,1);
% upper bound limit
ub=ones(cluster,1);

[gics,gfv,exf] =ga(@objfunc,cluster,[],[],[],[],lb,ub,[],options);

[idx2,cs,egr]=kmeanseg(I2,gics);
B2 = labeloverlay(I2,idx2);
gsim2=reshape(B2,row,col,3);

figure;
imshow(gsim2);
title('GA-Kmeans Image2');
[x2,y2]=ginput(1);


global sds;

I4=im2double(I4);
[row,col]=size(I4);
cluster=3;

L= row*col;
rns=(10/100)*L; 
rp=randperm(L);
sds=I4(rp(1:rns));

options=gaoptimset('PopulationSize',20,'PopulationType','doubleVector', ... 
                   'CrossoverFraction',0.7, 'Generations',100,'EliteCount',2, ...
                   'SelectionFcn', @selectionroulette,'CrossoverFcn',@crossoverarithmetic,...
                   'MutationFcn',@mutationadaptfeasible,'PlotFcns',@gaplotbestf) ;

               
% lower bound limit               
lb=zeros(cluster,1);
% upper bound limit
ub=ones(cluster,1);

[gics,gfv,exf] =ga(@objfunc,cluster,[],[],[],[],lb,ub,[],options);

[idx4,cs,egr]=kmeanseg(I4,gics);
B4 = labeloverlay(I4,idx4);
gsim4=reshape(B1,row,col,3);

figure;
imshow(gsim4);
title('GA-Kmeans Image4');
[x4,y4]=ginput(1);


%%
L1=idx1;
L2=idx2;
L4=idx4;
BW1=L1==L1(round(y1),round(x1));
BW2=L2==L2(round(y2),round(x2));
BW4=L4==L4(round(y4),round(x4));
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
cm1.Title = 'Kmeans+GA Clustering Confusion matrix';
cm1.RowSummary = 'row-normalized';
cm1.ColumnSummary = 'column-normalized';
% cm1.ClassLabels=class;

C2 = confusionmat(reshape(bw2,size(bw2,1)*size(bw2,2),1),reshape(final_output2,size(final_output2,1)*size(final_output2,2),1));

figure;
cm2 = confusionchart(C2,class);
cm2.NormalizedValues;
cm2.Title = 'Kmeans+GA Clustering Confusion matrix';
cm2.RowSummary = 'row-normalized';
cm2.ColumnSummary = 'column-normalized';
C3 = confusionmat(reshape(bw4,size(bw1,1)*size(bw1,2),1),reshape(final_output4,size(final_output4,1)*size(final_output4,2),1));

figure;
cm4 = confusionchart(C3,class);
cm4.NormalizedValues;
cm4.Title = 'Kmeans+GA Clustering Confusion matrix';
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
% 
