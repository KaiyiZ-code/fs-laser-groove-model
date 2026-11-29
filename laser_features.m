function [X, normalization] = laser_features(P, N, V, modelId, normalization)
P = P(:);
N = N(:);
V = V(:);
validateattributes(P, {'numeric'}, {'real','finite','positive','nonempty'});
validateattributes(N, {'numeric'}, {'real','finite','positive','numel',numel(P)});
validateattributes(V, {'numeric'}, {'real','finite','positive','numel',numel(P)});
validateattributes(modelId, {'numeric'}, {'scalar','integer','>=',1,'<=',7});
E = P .* N ./ V;
L = log(E);
if nargin < 5
    normalization.logMean = mean(L);
    normalization.logSD = std(L, 0);
    normalization.energyMean = mean(E);
    normalization.energySD = std(E, 0);
end
zL = (L - normalization.logMean) ./ normalization.logSD;
zE = (E - normalization.energyMean) ./ normalization.energySD;
p = P - 1.5;
n = N - 2;
v = (V - 40) ./ 20;
u = ones(size(P));
switch modelId
    case 1
        X = [u, zL];
    case 2
        X = [u, zL, zL.^2];
    case 3
        X = [u, p, n, v, p.^2];
    case 4
        X = [u, p, n, v, p.^2, p.*v];
    case 5
        X = [u, zE];
    case 6
        X = [u, zE, zE.^2];
    case 7
        X = [u, p, n, v, p.^2, p.*n, p.*v, n.*v];
end
end
