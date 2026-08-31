
%% opening fid = fopen(filename,permission)
% File identifier fid: a handle to refer to the file once open , 
% fopen returns a request status, if it's > 0 then we have data 

%if fid < 0
%    fprintf('error opening file\n');
%    return;
%end
% fprintf(>>>>fid<<<<,'%s\n',Title_1); Noote if you want to write in file 
% the first argument is the fid ,which means that we will write in this
% file not the cmd


% Permession : what we want to do with the file : 
% read, write , overwrite , append, etc.
%% Note 't' in the next commands tells matlab we are dealing with textfile

% r > reading
% w > writing this file and discard its content, if does not exist , creat it 
% a > append 
% + read and write
% t says its a text file

% 'rt' : open file for reading
% 'wt' : for writing ; discard existing contents
% 'at' : open or creat text file for writing ; append at
%        the end of file
% 
% 'r+t' : open and do not creat for reading & writing
% 'w+t' : open or creat text file for reading & writing ; discard existing contents
% 'a+t' : open or creat text file for reading & writing ; append at the end of file

%% Closing = fclose(fid)
%% Read file as a set of stings , one string per line
function view_text_file(filename)
fid = fopen(filename,'rt');
if fid < 0
    error('error opening file %s\n', filename);
end

% Read file as a set of strings, one string per line:
oneline = fgets(fid);
while ischar(oneline)
    fprintf('%s',oneline) % display one line
    oneline = fgets(fid);
end
fprintf('\n');
fclose(fid);