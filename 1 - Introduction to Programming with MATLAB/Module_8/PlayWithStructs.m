%% Play with structs
%% 1 declaration
player.name = 'Ali'
player.age  = 23
player.familyMembers.father = 'Muhammad'
class(player)
class(player.name)
class(player.age)
class(player.familyMembers)
whos
%% 1.2 declaration
account(1).number = 1234567;
account(1).balance = 5000;
account(1).owner.name = 'Muhammad Shaaban';
c = 'Mo@bank.com';
% To creat array of the same struct, give it another element.
account(2).number;
account(2).owner;
% Note :they are initialized as empty elements
account(2).balance = '1000' ;
account(2).owner = 'Yahia';
% in substructs , they do not have to have same fields
% so, next lines will produce error becuase those subfields does not exist
%>>>>> account(2).owner.name 
%>>>>> account(2).owner.email 
account(1:2).owner

%% 2 - usefull functions
%% 2.1 - isfield
% true if a struct has a field whose name is specified by a string
isfield(player,'familyMembers')
isfield(player,'father')
isfield(player,'familyMembers.father') % Do not check substruct fields
isfield(account(2),'owner')
%% 2.2 - setfield & rmfield (Remove field)
% assigns a value to a field , in dynamic manner, whose name is specified by a string 
% or if the field is not present, adds it and assigns it tahe value

player = setfield(player,'newfield_or_ExistedField','newValue')% Must be assign back 
% to the structure 
player = rmfield(player,'newfield_or_ExistedField') % Must be assign back 
% to the structure
player = setfield(player,'age',1)

%% 2.3 -  struct
% creat a struct with fields whose name are specified by strings
structName = struct('field1','val1','field2','val2','filed2','valn')