function indices = saddle(M)
    row_max = max(M,[],2);

    col_min = min(M,[],1);
    
    [row,col]=find((M == row_max).*(M == col_min));
    
    if isempty(col) || isempty(row)
    indices=[]
else

    for i=1:length(row)
        indices(i,:)=[row(i),col(i)];
       
    end
    end
end