function [prediction, rmse, mae, r2] = laser_loo(X, depth, lambda)
depth = depth(:);
validateattributes(depth, {'numeric'}, {'real','finite','numel',size(X,1)});
prediction = zeros(size(depth));
for i = 1:numel(depth)
    keep = (1:numel(depth))' ~= i;
    beta = laser_ridge_fit(X(keep, :), depth(keep), lambda);
    prediction(i) = X(i, :) * beta;
end
residual = depth - prediction;
rmse = sqrt(mean(residual.^2));
mae = mean(abs(residual));
r2 = 1 - sum(residual.^2) / sum((depth - mean(depth)).^2);
end
