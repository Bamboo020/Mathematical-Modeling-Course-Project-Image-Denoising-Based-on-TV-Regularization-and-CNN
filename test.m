tic
clear
clc
str='E:\Matlab\bin\bin\image\';
str_noisy='E:\Matlab\bin\bin\image_noisy\';
str_done='E:\Matlab\bin\bin\image_done\';
for i=1:10
    Im_ori=imread([str,num2str(i),'.png']);
    Im_ori_R=Im_ori(:,:,1);
    Im_ori_G=Im_ori(:,:,2);
    Im_ori_B=Im_ori(:,:,3);
    NoiseLevel = 25;
    sigma = (NoiseLevel*NoiseLevel)/(255*255);
    Im_noisy_R = imnoise(Im_ori_R, 'gaussian', 0, sigma);
    Im_noisy_G = imnoise(Im_ori_G, 'gaussian', 0, sigma);
    Im_noisy_B = imnoise(Im_ori_B, 'gaussian', 0, sigma);
    Im_noisy=cat(3,Im_noisy_R,Im_noisy_G,Im_noisy_B);
    Filename_noisy=strcat(str_noisy,num2str(i),'.png');
    imwrite(Im_noisy,Filename_noisy,'png');
    imageFPPA_R=FPPA(Im_noisy_R,0.24,17.5);
    imageFPPA_G=FPPA(Im_noisy_G,0.24,17.5);
    imageFPPA_B=FPPA(Im_noisy_B,0.24,17.5);
    imageFPPA=cat(3,imageFPPA_R,imageFPPA_G,imageFPPA_B);
    Filename_done=strcat(str_done,num2str(i),'.png');
    imwrite(imageFPPA,Filename_done,'png');
end
toc