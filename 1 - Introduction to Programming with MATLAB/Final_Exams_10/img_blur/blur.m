function output = blur(img,w)


[rows ,cols] = size(img);
output = (zeros(rows,cols)); %prealloc

    for r = 1 : rows

        for c = 1 : cols

        if (w >= r) % exceded the top boundaries, e.g. 1 - 3 
        first_row  = 1;
        else
         first_row = (r-w);
        end
%=======================================
        if (r + w >= rows) % exceded the bottom boundaries 
        last_row  = rows;
        else
         last_row = (r+w);
        end
%=======================================      
        if (w >= c) % exceded the left boundaries
        first_col  = 1;
        else
         first_col = (c-w);
        end
%=======================================
        if ((c + w) >= cols) % exceded the right boundaries 
        last_col  = cols;
        else
         last_col = (c+w);
        end
        sparseMatrix = img(first_row : last_row , first_col : last_col );
        output(r , c)  =( sum(sparseMatrix(:) )  /  length( sparseMatrix (:) ));
        %output(r , c)  =uint8( sum(sparseMatrix(:) )  /  length( sparseMatrix (:) ));

        end
    end
    output = uint8(output);
    
end