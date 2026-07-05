tic
clear
clc
str='E:\Matlab\bin\bin\test_black\';
str_noisy='E:\Matlab\bin\bin\test_black_noisy\';
str_done='E:\Matlab\bin\bin\test_black_done\';
for i=1:10
    Im_ori=imread([str,num2str(i),'.png']);
    NoiseLevel = 25;
    sigma = (NoiseLevel*NoiseLevel)/(255*255);
    Im_noisy = imnoise(Im_ori, 'gaussian', 0, sigma);
    Filename_noisy=strcat(str_noisy,num2str(i),'.png');
    imwrite(Im_noisy,Filename_noisy,'png');
    imageFPPA=FPPA(Im_noisy,0.24,17.5);
    Filename_done=strcat(str_done,num2str(i),'.png');
    imwrite(imageFPPA,Filename_done,'png');
end
toc