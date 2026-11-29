function beta = laser_ridge_fit(X, depth, lambda)
depth = depth(:);
validateattributes(X, {'numeric'}, {'2d','real','finite','nonempty'});
validateattributes(depth, {'numeric'}, {'real','finite','numel',size(X,1)});
validateattributes(lambda, {'numeric'}, {'scalar','real','finite','nonnegative'});
R = eye(size(X, 2));
R(1, 1) = 0;
beta = (X' * X + lambda * R) \ (X' * depth);
end
