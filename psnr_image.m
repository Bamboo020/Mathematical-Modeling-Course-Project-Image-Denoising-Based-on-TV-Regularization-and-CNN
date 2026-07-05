clc;
clear; 
Data_list = 'E:\Matlab\bin\bin\test_black\'; % 原图像库路径
Noisy_list='E:\Matlab\bin\bin\test_black_done\'; % 去噪后图像库路径
A=[];
img_list1 = dir([Data_list '*.png']);
img_list2 = dir([Noisy_list '*.png']); 
length(img_list1);
for i = 1:length(img_list1) 
imgData = imread([Data_list img_list1(i).name]); 
imgNoisy = imread([Noisy_list img_list2(i).name]); 
%[peaksnr,~] = psnr(imgData,imgNoisy);
%把每个结果依次放在数组A中
A(i)= psnrnumber(imgData, imgNoisy); 
sprintf('%d,%d',i,A(i));
end
PSNR = sum(A)/length(img_list1);
disp(PSNR);