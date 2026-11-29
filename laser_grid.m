function candidates = laser_grid(powers, passes, speeds)
validateattributes(powers, {'numeric'}, {'vector','real','finite','positive','nonempty'});
validateattributes(passes, {'numeric'}, {'vector','real','finite','integer','positive','nonempty'});
validateattributes(speeds, {'numeric'}, {'vector','real','finite','positive','nonempty'});
[P, N, V] = ndgrid(powers, passes, speeds);
candidates = [P(:), N(:), V(:)];
end
