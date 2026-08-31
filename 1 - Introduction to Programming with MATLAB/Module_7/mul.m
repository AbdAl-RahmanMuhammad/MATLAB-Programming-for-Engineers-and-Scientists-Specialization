function result = mul(A,B)
%% Explicit loop A.*B 
[rowA , colA] = size(A);
[rowB , colB] = size(B);
if (rowB ~= rowA || colB ~= colA )
    error ('number of rows and cols of each matrix must be equal');
    %because this is elementary multiplication , not Matrices multiplication
end
for r = 1:rowA
    for c = 1:colA
        result(r,c) = A(r,c) * B(r,c);
    end
end
%% Implicit Loop A.*B
A.*B
end