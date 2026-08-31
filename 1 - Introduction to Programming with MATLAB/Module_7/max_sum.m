function [summa , index] = max_sum(v,n)
if(n > length(v))
    summa = 0;
    index = -1;
    return
end
summa = -inf;
 index = -1;
current_sum = 0;
for ii = 1 : (length(v)-n +1)
% "- n"   to avoid exceding array limits
% " +1" because we will add the current value from the "n"consecutive
% elements , which means this elements is counted from  the "n"consecutive
    for jj = 0 : n-1 
 % we started from zero as we want to calculate the the current element as
 % we said before 
        current_sum = current_sum + v(ii+jj);
    end

if(summa < current_sum)
   summa = current_sum;
   index = ii;
   current_sum = 0;
else
    current_sum = 0;
end

end




end
%% Another solution

%     for ii = 1:length(v)-n+1
%          currentV = v(ii:(ii+n-1));
%          currentSumma = sum(currentV);