function depth = laser_predict(P, N, V, modelId, normalization, beta)
X = laser_features(P, N, V, modelId, normalization);
depth = X * beta(:);
end
