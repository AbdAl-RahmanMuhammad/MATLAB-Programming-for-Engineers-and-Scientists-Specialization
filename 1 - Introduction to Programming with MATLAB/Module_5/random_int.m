function x = random_int(range,n,m)
x = randi(range,n,m);
fprintf('The last element on the last row is %d.\n', x(n,m));
end