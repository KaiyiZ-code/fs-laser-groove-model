function [scores, predictions] = laser_compare(P, N, V, depth, lambdas)
validateattributes(lambdas, {'numeric'}, {'real','finite','nonnegative','numel',7});
scores = zeros(7, 6);
predictions = zeros(numel(depth), 7);
for modelId = 1:7
    X = laser_features(P, N, V, modelId);
    [predictions(:,modelId), rmse, mae, r2] = laser_loo(X, depth, lambdas(modelId));
    scores(modelId,:) = [modelId, size(X,2), lambdas(modelId), rmse, mae, r2];
end
end
