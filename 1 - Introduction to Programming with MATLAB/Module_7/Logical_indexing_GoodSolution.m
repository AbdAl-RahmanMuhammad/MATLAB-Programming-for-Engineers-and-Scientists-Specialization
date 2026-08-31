%% Logical indexing Good Solution
% Problem:
% given a vector, v,of scalars, creat a second vector
% w that contains only the non-negative values of v
w = [];
for ii = l:length(v)
    if v(ii) >= 0
        w = [w v(ii)]; % append the newest element to the last element in w
    end 
end
