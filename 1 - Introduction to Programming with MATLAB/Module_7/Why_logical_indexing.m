%% This script shows why the logical indexing can save time 
% to assign values in x that bigger than certain value , you have two ways 
w = [ ];
t = 1:360;
x = sind(t);
%% first way 
for ii =  1 : length (x)
    if x(ii) >= 0
        w = [ w  x(ii)*2 ];
    end
end
hold on 
plot(w); plot(x)
legend('w','x')
hold off
%% Second way 
w = x(x>=0) * 2;
hold on 
plot(w); plot(x)
legend('w','x')
hold off
%% Another Examples 
%% to change specific value 
rng(0)
M = randi([-50,10], 5)
M(M<0) = 0
M(M==0) = [1:15] % if number of elements in the assigned vector not equal 
% the zeroes in your M , this Error will appear 
% :Unable to perform assignment because
% the left and right sides have a different number
% of elements.
M(M<8) = M(M<8) +20 
 