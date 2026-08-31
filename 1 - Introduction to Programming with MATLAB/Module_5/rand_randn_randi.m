%% you can use >> doc <function name> for better understanding
%% randi >> return intgers only ,others return noromal distributed numbers
randi(10,5,4) %from 1(default) to 10 . 5x4 matrix 
randi([0 10],5)%from 0 to 10 . 5x5 matrix
randi([0 1],5,4)
%% rand  from 0 to 1 ALWAYS  
% to change the range 
rand (4) % 4 x 4 matrix 
rand(3,6) % 3 x 6  matrix
% bias the range 
1 + rand(3,6)*9; %from 1 to 10
%check also MyRand funciton in Module 2
%% randn from -inf to +inf uniform distribution
randn(4,5)
%% use rng(0) to RESET THE PSEUDO GENERATOR
rng(0)
randi(10,5,4)
rng(0)
randi(10,5,4) 
% note it produces the same numbers, but if you did not use it will 
% generate different numbers 
randi(10,5,4) 
fprintf('\n like this  :D \n')