function too_young = under_age(age,limit)
if (nargin < 2)

    limit = 21;
    
end
if(age < 0 || limit < 0)
    fprintf('input arguments must be positive scalars\n')
    return
end

too_young = (age < limit);

end

