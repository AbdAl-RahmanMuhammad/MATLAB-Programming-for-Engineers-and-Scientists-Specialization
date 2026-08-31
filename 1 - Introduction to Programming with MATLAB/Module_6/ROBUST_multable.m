function [table,summa] = ROBUST_multable(n,m)

% When you write a comment between the function declaration and the code, 
% Matlab acts with your function like a built-in function and print this
% comment when you write 'help' command with the function name.
%
% For Example : 
% help ROBUST_multable 
%
% >> will print all these comments
% including this comment HERE :) 


if nargin < 1
    error('must have at least one input argument');
end

if nargin < 2
    m = n;
elseif (~isscalar(m) || m < 1 || m ~= fix(m))
        error('m needs to be positive intger and scalar :p');
end
if (~isscalar(n) || n < 1 || n ~= fix(n))
        error('m needs to be positive intger');
end

table = (1:n)'*(1:m);
if nargout ==2
    summa = sum(table(:));
end