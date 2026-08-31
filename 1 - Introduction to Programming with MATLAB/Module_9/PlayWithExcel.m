%%  : xlsread 
    % ***********************************
    % *** xlswrite and xlsread is not recommended ***
    % ***********************************
SheetNumber = 1;
SheetName = 'ifExisted';
CellAddress = 'D15';
ManyCellAddress = 'D15 : E17';
% Note : the colon in 'D15 : E17' Not a Matlab 
% colon operator . It means D15 the top right corner and E17 the bottm left corner


[num,txt,raw] = xlsread('Nashville_climate_data.xlsx');
[~,~,raw] = xlsread('Nashville_climate_data.xlsx');
% Ignore outputs by ~

%% Access Specific Cell 
[~,~,raw] = xlsread('Nashville_climate_data.xlsx',SheetNumber,CellAddress)
[~,~,raw] = xlsread('Nashville_climate_data.xlsx',SheetNumber,ManyCellAddress)


%% xlswrite
xlswrite('Nashville_climate_data.xlsx',50,SheetNumber,CellAddress)

[~,~,raw] = xlsread('Nashville_climate_data.xlsx',SheetNumber,CellAddress)

xlswrite('Nashville_climate_data.xlsx',10,SheetNumber,CellAddress)

[~,~,raw] = xlsread('Nashville_climate_data.xlsx',SheetNumber,CellAddress)