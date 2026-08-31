function indices = saddle(M)
rowCounter = 1;
flag = 0;
for ii = 1 : size(M,1)
    [Max_row , col_index] = max(M(ii,:),[],2);
    indx_of_equal_Max_row = find(M(ii,:) == Max_row);
    
    for jj = indx_of_equal_Max_row
        [Min_col , row_Index] = min(M(:,jj),[],1);

        if(Max_row == Min_col)

            indices(rowCounter,[1 2]) = [ii jj];
            rowCounter = rowCounter +1;
            flag = 1;

        else 
            continue;
        end
    end

end
    
    if(~flag)
        indices = [];
        return;
    end

 
end
%% My old Solution
% function [indices]=saddle(M)
% saddle_point=[];
% indices=[];
% Ndex=[];
% number=[];
% [rows,col]=size(M);
%   if rows==1 || isscalar(M)
%     Indices= find(M==max(M));
% 
%       indices=[ 1 Indices(1) ] ;
%    for counter= 2:length(Indices)
%        indices=[  indices ; 1 Indices(counter) ] ;
% 
%    end
%     return
%   end
% for ii=1:rows
% [num,ndex]=max(M(ii,[1:end]));
% Ndex=[Ndex ndex];
% number=[number num];
% 
% end
%   % we need to do tafre3a for vector cases 
% 
% 
% Min=min(M);
%  for jj=1:length(number)
%    if number(jj)<=Min(Ndex(jj))
% saddle_point=[ saddle_point number(jj)];
% 
%    end
%  end
%  if isempty(saddle_point)
%      indices=[];
%      return
%  end
%  for zz=1:length(saddle_point)
%  for xx=1:col
%      for yy=1:rows
%          if saddle_point(zz)==M(yy,xx)
%              indices=[indices;yy xx];
% 
%          end
%      end
%  end
%  end
% 
% end
