function [selected, stageCounts] = laser_screen(candidates, depth, bounds, target)
depth = depth(:);
validateattributes(candidates, {'numeric'}, {'2d','real','finite','ncols',3});
validateattributes(depth, {'numeric'}, {'real','finite','numel',size(candidates,1)});
validateattributes(bounds, {'numeric'}, {'real','finite','numel',2,'increasing'});
validateattributes(target, {'numeric'}, {'real','finite','scalar'});
stageCounts = [numel(depth), 0, 0, 0, 0];
selected = zeros(0, 4);
keep = find(depth >= bounds(1) & depth <= bounds(2));
stageCounts(2) = numel(keep);
if isempty(keep)
    return
end
keep = keep(candidates(keep,1) == min(candidates(keep,1)));
stageCounts(3) = numel(keep);
keep = keep(candidates(keep,2) == min(candidates(keep,2)));
stageCounts(4) = numel(keep);
ranking = [abs(depth(keep) - target), candidates(keep,3), keep];
ranking = sortrows(ranking, [1,2,3]);
i = ranking(1,3);
selected = [candidates(i,:), depth(i)];
stageCounts(5) = 1;
end
