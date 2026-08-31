function distance = get_distance(city1,city2)
[~,~,raw] = xlsread('Distances.xlsx');
flag = [0 0];
% City vaildation
for ii = 2 : size(raw,1)
    if strcmp(raw{1,ii},city1) 
        flag(1) = 1;
        city1_indx = ii;
    end
    if strcmp(raw{1,ii},city2)
        flag(2) = 1;
        city2_indx = ii;
    end
end
    %% Very bad bug if city1 == city2
%     if strcmp(raw{1,ii},city1) 
%         flag(1) = 1;
%         city1_indx = ii;
%     elseif strcmp(raw{1,ii},city2)
%         flag(2) = 1;
%         city2_indx = ii;
%     else
%         continue;
%     end

if ~(flag(1) && flag(2))
    distance = -1;
    return
else
    distance = raw{city1_indx,city2_indx};
end