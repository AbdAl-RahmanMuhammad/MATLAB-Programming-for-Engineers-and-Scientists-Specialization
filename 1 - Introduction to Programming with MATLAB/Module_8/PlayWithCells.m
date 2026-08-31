%% 1 - Write multiple lines in one page
page{1} = 'I love'; %% this line = *ptr[1]  = 'text' in C
% page is an array of pointer

page{2} = 'My Mother';
page{3} = 'El7amdulilah';
page{1} %% access individual elements in the cell 
page{6}  = 0;
page{[4 5]}
page  %printing all the elements which the cell points to
%% 2 - 
size(page{1}) % *ptr[1] 
size(page)
class(page)
class(page{1})
class(page{6})
whos
%% print it 
fprintf('\n');
for ii = 1:length(page)
    fprintf('%s\n',page{ii});
end
fprintf('\n');
%% Creat Cell Array
p = cell(2,3) % blank ,[], means each pointer ,cell, contains 
% the address of empty array.

p{1,1} = 'a'; % p{1,1} = *ptr[1][1]
p(1,1)       % p(1,1) =  ptr[1][1] 
% Here You are showing  the first ptr itself 
% MATLAB DOES NOT LET YOU LOOK AT NUMERIC ADDRESS OR CHANGE IT !
class(p(1,1)) 
class(p{1,1})
% Remeber p is pointer to array of pointers 
class(p)

p{1,2} = 1;
class(p(1,2))
class(p{1,2})

p{1,3} = 'Matlab';
class(p(1,3))
class(p{1,3})



rng(0);
p{2,3} = [1 2 3; 4 5 6 ; 7 8 9]
p{2,3}(3,3) % you accedd the array itself
class(p(2,3));
class(p{2,3});

p
%% Another way for declaration 
address1 = {[1 2] , [10 , 20]}
address2 = address1
address1{1,1} = 'Great you are still here'
address2{1,1} % did not change because
% That model doesn't allow a2 to point to the same objects as a1, 
% ​in fact no two cell pointers can point at the same object.
% ​what happens when MATLAB carries out the assignment a2 equals a1 up here,
% ​is that it first copies all the objects pointed at by a1,
% ​then makes a2 point to the copies
%% There are usefull function for cells,
% and another type of pointers that act like C language
