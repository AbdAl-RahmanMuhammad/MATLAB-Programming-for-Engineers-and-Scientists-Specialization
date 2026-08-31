function [table , summa] = multable(row , col)
if nargin < 2
    col = row;
end
table = (1:row)' * (1:col); %it's called outter product in linear algebra
if nargout ==2
    summa = sum(table(:));
end