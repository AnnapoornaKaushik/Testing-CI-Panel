function fig = PlotSunHist(timeVec, sunVisibility)
%PLOTSUNHIST Plot sun visibility history over time
%   fig = PlotSunHist(timeVec, sunVisibility)
%
%   Inputs:
%       timeVec       - time vector in seconds
%       sunVisibility - logical array of sun visibility

fig = figure('Name', 'Sun Visibility History');

% Convert time to hours
timeHours = timeVec / 3600;

% Plot visibility
area(timeHours, sunVisibility, 'FaceColor', [1 0.8 0], 'EdgeColor', 'none');
hold on;
plot(timeHours, sunVisibility, 'k-', 'LineWidth', 0.5);

xlabel('Time (hours)');
ylabel('Sun Visible');
title('Satellite Sun Visibility History');
ylim([-0.1, 1.1]);
yticks([0, 1]);
yticklabels({'Eclipse', 'Sunlit'});
grid on;

% Calculate eclipse percentage
eclipsePercent = (1 - mean(sunVisibility)) * 100;
text(0.02, 0.95, sprintf('Eclipse: %.1f%%', eclipsePercent), ...
    'Units', 'normalized', 'FontSize', 10);
end
