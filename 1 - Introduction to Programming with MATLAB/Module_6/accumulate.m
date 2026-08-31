function total = accumulate(n)
persistent summa; % this keyword save the variable value between function calls 
% to clear its value >> clear <function name> or restart MATLAB

if isempty(summa)
    summa = n; 
else 
    summa = summa + n;
end
total = summa; 