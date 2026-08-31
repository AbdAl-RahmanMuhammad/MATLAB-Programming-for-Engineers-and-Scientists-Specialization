function admit = eligible (v,q)
if(v < 0 || q < 0)
    fprintf('input arguments must be positive scalars\n')
    return
end
avg = (v + q)/2;
admit = (avg >= 92) && v > 88 && q > 88;
end