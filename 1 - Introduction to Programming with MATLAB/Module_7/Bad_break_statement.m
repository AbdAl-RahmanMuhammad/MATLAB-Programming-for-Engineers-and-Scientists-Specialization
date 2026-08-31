% This code generates a random matrix and iterates through it row by row, 
% replacing large numbers (≥ 500) with 0. It stops processing the matrix entirely 
% as soon as it finishes a row that contains a small number (< 500).
rng(0)
A = randi([1,1000],5,6)
row = size(A,1);
col  = size(A,2);
for ii = 1 : row
    for jj = 1 : col
        if(A(ii,jj) >= 500)
            A(ii,jj) = 0;
        else
            break; 
        end
    end
end
A
