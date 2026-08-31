%% Strings are array of char and you can do array stuff with it
title = 'Matlab with Abdulrahman';
title(5)
length (title)
title(1:6)
title(end-5:end)
%% compare unequal dimension arrays
txt1 = 'five'
txt2 = ' five '
txt1 == txt2
%Arrays have incompatible sizes for this operation.
%% compare equal dimension arrays
title = 'MATLAB with Abdulrahman';
a  =title(1:6);
b = title(6: -1 : 1)
a == b
%% How to code a message :)
message = 'Let''s to skip class today!'
code = double(message)
secret = char (code + 3)
truth  =  char (secret - 3)
%% 2D array of char
% >>>>>>> friends = ['Ali'; 'Saad' ; 'Ahmed'] <<<<<<<<<<<<<<<
% Erroe for previous comment:
% Dimensions of arrays being concatenated are not consistent.
friends = ['Omar'; 'Saad' ; 'Badr'] 
friends = ['Ali', 'Saad' , 'Ahmed'] %will makeit as 'AliSaadAhmed'
friends' %you can  transpose it
%% String function
%% 1 - findstr()
%finds the positions of a substring in a string
% Find string within another, longer string
%     This MATLAB function searches the longer of the two input arguments for
%     any occurrences of the shorter argument and returns the starting index
%     of each occurrence.
title = 'Matlab with Abdulrahman Matlab';
findstr(title,'a')
%% 2 - strfind()
str = 'Find the starting indices of substrings in a character vector';
k = strfind(str,'in')
%% 3 - num2str(123) & str2num('123')
str = num2str(123) 
num = str2num('123')

%% 4 - strcmp strcmpi 
% compare strings
txt1 = 'MatLab'
txt2 = 'Lab'
txt3 = 'lab'
a = strcmp(txt1,txt2)
b = strcmp(txt1(4:6),txt2)
c = strcmp(txt1(4:6),txt3)

% strcmpi : 'i' stands for ignoring case
d = strcmpi(txt1(4:6),txt3)
%% 5 - lower & upper 
% change to lower and upper case letter
title = 'Matlab with Abdulrahman';
lower(title)
upper(title)
%% 6 - sprintf
%  the only difference from fprintf is that sprintf
% ​puts its result into its output argument. 
title = 'Matlab with Abdulrahman';
Str = sprintf('%s',title)
class(Str)
fprintf('%s\n',title)
%% Arithmtic
pie = pi;
Pie = 'pi';
pie + 1
Pie + 1 % it's changed Pie to double >> double(Pie) + 1