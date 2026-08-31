function y = approx_sqrt(x)
y = x;
error_PercentageLimit = 1e-6;
while abs(y^2 - x) > error_PercentageLimit * x
    y = (x/y + y)/2;
end
fprintf('Error between real square root function and our function:\nsqrt(x) - approx_sqrt(x) = %f',(sqrt(x)-y))
end