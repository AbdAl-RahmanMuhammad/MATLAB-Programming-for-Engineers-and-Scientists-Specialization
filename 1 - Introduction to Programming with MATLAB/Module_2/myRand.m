%% First Funciton is the only one you call in cmd Window
function [a,s] = myRand(row,col,low,high)
a = low+ rand(row,col)*(high-low);
s = sum(a(:));
