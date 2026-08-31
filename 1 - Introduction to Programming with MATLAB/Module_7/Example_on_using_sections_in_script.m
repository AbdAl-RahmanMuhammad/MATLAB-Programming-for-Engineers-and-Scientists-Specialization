%%Example on using section in script
%% example 1
% Skipping is accomplished in while condition 
ii = 1; 
while ii < length(readings) && readings(ii) <=100
    readings(ii) = 0;
    ii = ii + 1;
end
readings
%% example 2
% Skipping is acomplished with a break statement
for ii = 1: length(readings)
    if readings(ii) > 100
        break;
    else 
        readings(ii) = 0;
    end
end
readings
%% example 3
% shows that for -loop index retains is last value
% after the loop is exited . It's similar to example 2,
% but omits the stting of values to 0 and prints the 
% index of the first reading above 100.
for ii = 1:length(readings)
    if readings(ii) > 100
        break;
    end
end
if(ii == length(readings) && readings(ii) <= 100 )
fprintf('There is no number bigger than 100\n');
else
fprintf('First reading above 100 is at index %d.\n',ii);
end
