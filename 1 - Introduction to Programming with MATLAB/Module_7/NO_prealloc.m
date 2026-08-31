%% No prealloc
N = 5000;
for ii = 1:N
    for jj = 1:N
        A(ii,jj) = ii*jj;
      % ^Read the  message under Matrix A in the Yellow line %
    end

end

%% Prealloc
A = zeros(N);
for ii = 1:N
    for jj = 1:N
        A(ii,jj) = ii*jj;
    end

end
%% Excution Time  Comparison
% In the cmd, write : 
% tic;
% NO_prealloc(50);
% toc
% it will take about 44 sec , depending on your computer
%% Why prealloc  takes less time than No prealloc
% because in No prealloc , Matlab does not know the size of the array so at
% every time we add new row , Matlab searchs for new place in the Ram,
% and copy the entire existing elements in the array before adding new ones
% which called Memory allocation.
% Okay, but Why? Because array must be next to each other in the ram like
% in C