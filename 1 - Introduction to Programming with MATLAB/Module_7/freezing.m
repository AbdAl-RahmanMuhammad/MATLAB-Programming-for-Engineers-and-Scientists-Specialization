function numfreeze = freezing(T)
T = T(T < 32)
numfreeze = length(T);
end