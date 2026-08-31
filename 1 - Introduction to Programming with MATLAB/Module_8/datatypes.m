%% 1
class(sqrt(-1));
%% 2
whos % prints all variable in the workspace and their size and data type
%% 3
class('Sup')
%% 4
class(3 < 4)
%% 5 function to check data types
% class
% isa
x = 10
isa(x,'char') 
x = 'a'
isa(x,'char') 
%% 6 Range Check
% intmax('uint32' or 'uint64' ...), intmin('int8')
intmax('uint32')
intmin("int8")
%realmax('double'), realmin('single')
realmax("double")
realmin('single')

%% 7 Conversion
% Name of funvtion = namve of desired datat type
x = 10
class(x)
% it clips it . NO OVER FLOW , Not like C
k = uint8(256)
k = uint8(500)
k = uint8(-1)
z = int8(-1000)
class(k)

%% Arithmetic operators 
% At different data types: mixed mode arithmetic
% many rules and restriction (Casting , overflow , resolution loss)