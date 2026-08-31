% This code generates a random matrix and iterates through it row by row, 
% replacing large numbers (≥ 500) with 0. It stops processing the matrix entirely 
% as soon as it finishes a row that contains a small number (< 500).

found = false;
rng(0)
A = randi([1,1000],5,6);
for ii = 1 : size(A,1)
    for jj  = 1 : size(A,2)
        if(A(ii,jj) >= 500)
            A(ii,jj) = 0;
        else
            found = true;
            % Note you can use return statement 
             % if you are using a function instead of break
        end
    end
    if(found)
        break;
    end
end
A