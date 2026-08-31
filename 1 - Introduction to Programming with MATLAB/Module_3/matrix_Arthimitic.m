A = [1:5; 6:10; 11:15; 16:20];
[ r , c ] = size(A);
row_v = ones(1 , r);
col_v = ones(c , 1);
result = row_v * A * col_v