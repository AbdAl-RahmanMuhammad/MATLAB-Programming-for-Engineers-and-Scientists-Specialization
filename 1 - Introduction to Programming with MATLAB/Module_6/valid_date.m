function valid = valid_date(year,month,day)
if nargin < 3
    error('Function must have 3 input argument');
end

% Checking year input
 if(~isscalar(year) || year < 1 || year ~= fix(year))
        valid = false;
        return;
 % Checking month input
elseif(~isscalar(month) || month < 1 || month > 12 || month ~= fix(month))
        valid = false;
        return;
 % Checking day input
elseif(~isscalar(day) || day < 1 || day > 31 || day ~= fix(day))
        valid = false;
        return;
 end
isleap = (~mod(year,4) && (mod(year,100))  || ~(mod(year,400))   );

if ((~isleap && month == 2 && day == 29) || (month == 2 && day > 29))
valid = false;
return;

elseif((month == 4 ||month == 6 ||month == 9||month == 11) && day == 31)
valid = false;
return;

else
    valid =  true;
end