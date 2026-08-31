%% Logical indexing Bad Solution
% Problem:
% given a vector, v,of scalars, creat a second vector
% w that contains only the non-negative values of v
w = [];
jj = 0;
for ii = l:length(v)
    if v(ii) >= 0
        jj = jj + 1;
        w(jj) = v(ii);
    end 
end
