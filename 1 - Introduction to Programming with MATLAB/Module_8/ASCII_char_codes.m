v = ' ' : '~'
fprintf('\n'); 
for ii = 33:126 
    fprintf('%s',char(ii)); 
    
    % you don't need to use char() and write ii  as %s expects to a char
    % so it will change the number to char
    %fprintf('%s',ii); 
end
fprintf('\n');
fprintf('%s',10); % 10 in ASCII  is new line char