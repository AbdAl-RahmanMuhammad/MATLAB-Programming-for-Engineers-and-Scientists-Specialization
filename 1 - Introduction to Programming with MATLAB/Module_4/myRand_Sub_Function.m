%% First Funciton is the only one you call in cmd Window
function [a,s] = myRand_Sub_Function(row,col,low,high)
a = low+ rand(row,col)*(high-low);
s = sumAllElements(a);


%% sum_all function used as input for myRand fucntion
function sum_all = sumAllElements(M)

        global v 
        % you can't combine assign to global variable in its definition like global v = M(:);
        v = M(:);
        sum_all = sum(v);
% you can access this global variable 'v' by writing global variable in the
% cmd, then you run the function . You will notice that its Value has been
% changed, or if you run before the decalration , it will appear by its
% value in the workspace