function fig = VisualizeOrbit(posHistory, timeVec)
%VISUALIZEORBIT 3D visualization of satellite orbit with time coloring
%   fig = VisualizeOrbit(posHistory, timeVec)
%
%   Inputs:
%       posHistory - Nx3 position history [x, y, z] in km
%       timeVec    - time vector for color coding

fig = figure('Name', 'Orbit Visualization');

% Plot Earth
[X, Y, Z] = sphere(50);
R_earth = 6371;
surf(X*R_earth, Y*R_earth, Z*R_earth, 'FaceColor', [0.3 0.6 1], ...
     'EdgeColor', 'none', 'FaceAlpha', 0.7);
hold on;

% Plot orbit with time-based coloring
if nargin > 1 && ~isempty(timeVec)
    % Color by time
    c = timeVec / max(timeVec);
    scatter3(posHistory(:,1), posHistory(:,2), posHistory(:,3), ...
             5, c, 'filled');
    colorbar;
    colormap(jet);
    cb = colorbar;
    cb.Label.String = 'Normalized Time';
else
    plot3(posHistory(:,1), posHistory(:,2), posHistory(:,3), ...
          'r-', 'LineWidth', 1.5);
end

% Mark start and end points
plot3(posHistory(1,1), posHistory(1,2), posHistory(1,3), ...
      'go', 'MarkerSize', 10, 'MarkerFaceColor', 'g');
plot3(posHistory(end,1), posHistory(end,2), posHistory(end,3), ...
      'rs', 'MarkerSize', 10, 'MarkerFaceColor', 'r');

xlabel('X (km)');
ylabel('Y (km)');
zlabel('Z (km)');
title('Satellite Orbit Visualization');
axis equal;
grid on;
legend('Earth', 'Orbit', 'Start', 'End', 'Location', 'best');
end
