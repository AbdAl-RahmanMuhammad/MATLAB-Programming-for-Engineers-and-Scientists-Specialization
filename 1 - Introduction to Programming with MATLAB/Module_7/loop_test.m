function loop_test(N)
total = 0;
for n = 1:N
    n
    total = total + n;
end
fprintf('total : %d\n',total);
end