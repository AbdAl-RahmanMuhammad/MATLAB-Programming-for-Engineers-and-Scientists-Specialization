function k = next_prime(n)
if(~isscalar(n) || n < 1 || n ~= fix(n))
        k = false;
        return;
end
k = n + 1;
while(~isprime(k))
    k = k + 1;
end
end