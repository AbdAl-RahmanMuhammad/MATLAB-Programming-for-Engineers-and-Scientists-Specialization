%% Logical indexing Examples
%% 1
 z =  [ 4 -1 7 ] > [5 -9 6]
%% 2
 c = [ 2>1, 2<1, ~(3>2 && 4>5)]
%% 3
 a = logical ([ 1 -2 0 0 9.2 -2])
%% 4
c = [ 2>1,  2<1,  ~(3>2 && 4>5) ];
zz = 1:3; 
zz(c) % means: Select only elements of C that have true values
% Note c must be <= no of elements in z 
% if you make c 4-elements, ...
% and z 3-elements an error would happen.

 %% 5
 rng(0);
 a = logical ([ 1 -2 0 0 9.2 -2])
 r = randi (10,1,6)
 r(a)
%% 6 remove -ve Volts 
v = [ 56, 34, -2, 7, 209, 53, 30,-3, 5 , 45]
v = v(v >= 0) % or K = (v >= 0) then, v = v(K)
%% 7 gate voltage treshold example
rng(0);
gateVoltage = randi(20,1,10)
gateVoltage >= 15
Mosfet_ON_Voltage = gateVoltage(gateVoltage >= 15)
%% 8 Assign values by logical indexing
% Replace -ve values with zeroes
rng(0);
v = randn(1,6)
v(v < 0) = 0
%% 9 Assign by logical index when you have vector on the right side
rng(0);
v = randn(1,6)
v(v < 0) = [100 200] 
% Note: Matlab will assign the vector values in order

%% 10 Logical indexing on both sides.
% Add 100 to -ve Values.
rng(0);
x = randn(1,6)
x(x < 0) = x(x < 0) + 100
%What happened 
% right side x(x < 0)  produce 2-element vector
% [-2.2588  -1.3077] + 100
% that contains the those -ve values.Then, we add them to 100
% [97.741    98.692]
% left side x(x < 0) change only the values 
% that corresponds to the true values 
% of the expression (x < 0) like Example 9
%-----------------------------------------------
%% 10.1 logical indexing for arrays
A = [1 2 3 ; 4 5 6]
B = A(A>2)
%note :A(A>2) will lead to this matrix:
fprintf('A(A>2) will lead to this matrix\n%20d\n%6d%6d%6d\n',[3,4,5,6])
%              3
% 4     5    6
% and as we said before Matrices 
% each row must have the same number of elements 
%-----------------------------------------------
% So What happened ? Matlab does not save the 2x3 shape, but
% he stack the columns of A to one col vector,
% before it does logical index . Steps below
A_col_major = A(:)
A_col_major = A_col_major(A_col_major>2)
%% 10.2 Strict Rule ( No Exception )
% When you use logical indexing to ...
% an array on the right side of an assingment,
% Then if the array is not a simple vector , it will always 
% converted to a column vector in column major order
A = [1 2 3 ; 4 5 6]
B = A(A>0)
%% 10.3 Logical index to an array in the left side of an assignment
rng(0);
v = randn(5)
v(v < 0) = [101 : 108] 
% Two Important Notes : 
% 1 - The elements are distributed in col major order
% 2 - In an assignment A(I) = B, The number of elements in B and I must be
% the same 
% For Example try [100 : 108]
%-------------------------------------------------
%% 10.4 Logical index to an array on both sides
rng(0);
v = randn(5)
v(v > 0.1) = sqrt(v(v > 0.1))
%% Last Example 
A = [ 89 82 11 53;  33 5  59 42]
B = [ 34 44 52 64 ; 62 73 58 99]
leftsided_len   = length(A(A>B) - B(A>B))
right_side_len = length(A(A>B))
A((A>B)) = A(A>B) - B(A>B)
% It worked becaus the previous rule 
% In an assignment A(I) = B, The number of elements in B and I must be
% the same 
% try on the right : 1 then [1 2]