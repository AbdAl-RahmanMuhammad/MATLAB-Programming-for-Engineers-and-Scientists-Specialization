function f = fibo(n)

f(1) = 1;
f(2) = 1;
for ii = 3 : n 

f(ii) = f(ii-1) + f(ii-2);
end
end



