% function charnum = char_counter (fname,character)
% fid = fopen(fname,'rt');
% if fid < 0 || ~ischar(character)
%     charnum=-1;
%     return;
% end
% charnum = 0;
% oneline = fgets(fid);
% while ischar(oneline)
%     for ii = 1:length(oneline)
%         if(oneline(ii) == character)
%             charnum = charnum +1;
%         end
%     end
%     oneline = fgets(fid);
%     end
% fprintf('\n');
% fclose(fid);
% 
% end
% _Another Solution_______________________________________________________
function charnum=char_counter(fname,character)
fid=fopen(fname,'rt');
if fid<0 || ~ischar(character) %checks if the file is valid and if it is a visible character or not using OR operator
    charnum=-1;
    return;
end
x=fscanf(fid,'%c'); %fscanf scans the entire file and stores it in a column vector x
x==character
find(x==character)
charnum=length(find(x==character)); %find() finds all the characters that are required and stores the indices in a vector. The length of this vector gives the number of characters
 % find   Find indices of nonzero elements.
 %    I = find(X) returns the linear indices corresponding to 
 %    the nonzero entries of the array X.  X may be a logical expression. 
 %    Use IND2SUB(SIZE(X),I) to calculate multiple subscripts from 
 %    the linear indices I.
  
end