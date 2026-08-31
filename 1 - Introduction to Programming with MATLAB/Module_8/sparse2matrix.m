function matrix = sparse2matrix(cellvec)
matrix = cellvec{2} * ones(cellvec{1}(1),cellvec{1}(2));
% or >> ones(cellvec{1});
for ii = 3 : length(cellvec)
    matrix( cellvec{ii}(1,1) , cellvec{ii}(1,2) ) = cellvec{ii}(1,3);
    % or matrix(cellvec{ii}(1),cellvec{ii}(2))=cellvec{ii}(3);
end
end

%% Course Solution 
% function M = sparse2matrix(cellvec)
%     sz  = cellvec{1};
%     val = cellvec{2};
%     M = val*ones(sz);
%     for i = 3:length(cellvec)
%         el = cellvec{i};
%         M(el(1), el(2)) = el(3);
%     end
% end