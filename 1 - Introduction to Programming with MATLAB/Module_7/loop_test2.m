% 1. Define two test arrays (vectors) of the same size
%u = [10, 25, 30, 50, 100];
%v = [2,  5,  15, 20, 99];
function w = loop_test2(u, v)
    % Calculates the element-wise difference between two arrays.
    % u and v must be of the same dimensions.

    %% Method 1: Explicit Loop
    % It is highly recommended to preallocate 'w' to make the loop run faster
    w = zeros(size(u)); 
    
    for ii = 1:length(u)
        w(ii) = u(ii) - v(ii);
    end
    
    %% Method 2: Implicit Loop (Vectorized)
    % In MATLAB, this is the preferred, most efficient method.
    % To use this instead, delete the loop above and just use:
     w_implicit = u - v
     %the implicit method (w = u - v;) is universally preferred in MATLAB.
     % You don't have to worry about length, numel, or size.
     % MATLAB automatically recognizes the shape of the input
     % whether they are 1D vectors, 2D matrices, 
     % or 3D arrays—and applies the subtraction perfectly across all dimensions.

end