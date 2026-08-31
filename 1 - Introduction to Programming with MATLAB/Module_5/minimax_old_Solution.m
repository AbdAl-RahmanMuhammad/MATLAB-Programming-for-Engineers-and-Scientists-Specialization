% function [mmr,mmm] = minimax (M)
% maxINrows = max(M(1:end,1:end)');
% minINrows = min(M(1:end,1:end)');
% mmr = maxINrows - minINrows;
% mmm = max(maxINrows)- min(minINrows);
% 
% 
% end
function [mmr, mmm] = minimax_old_Solution(M)
    maxInRows = max(M, [], 2);
    minInRows = min(M, [], 2);
    mmr = maxInRows - minInRows;
    mmm = max(M(:)) - min(M(:)); %change it to col vector to avoid 
    % creat a row vecotr of contains the maximum value of each col
    end
    