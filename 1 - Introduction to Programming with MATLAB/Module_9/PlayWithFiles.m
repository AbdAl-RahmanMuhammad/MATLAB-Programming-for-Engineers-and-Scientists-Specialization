
%% play with files
clc
pwd % it prints the directory
['add this text to the dir',strrep(pwd,'\','/')] % string replacment
%strrep says : any '\' in pwd replace it with '/'
contents = ls % ls produces array of char of the files in the current dirctory
whos contents
%% Change directory
parentdir = 'D:\EDUCATION\Programming\Matlab course\MATLAB CODEZ';
cd(parentdir)
%% 
cd('Week1_codes\screenShots\')
%% 
cd ..
%%
cd ../../
%%
ls("screenShots") % Shows what inside the folder
ls screenShots
%% 
mkdir('Week2')
%%
rmdir("Week2")
%%
save  % saves variables in the work space with default
% name matlab.mat , but it overwrite the current 
% matlab.mat ,if you have one , with the new data  , so 
% write another name next to  save command
% Example :
rs = 10; Ls = 1e-3;
save motorParameter % you can save certain variables also  
% save motorParameter Ls
%%
clear
%%
load motorParameter.mat
%%
load motorParameter.mat rs
