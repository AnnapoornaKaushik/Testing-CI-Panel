function fig = PowerUsedPlot(timeVec, powerGen, powerUsed)
%POWERUSEDPLOT Plot power generation vs consumption over time
%   fig = PowerUsedPlot(timeVec, powerGen, powerUsed)
%
%   Inputs:
%       timeVec   - time vector in seconds
%       powerGen  - power generated array (W)
%       powerUsed - power consumed array (W)

fig = figure('Name', 'Power Budget');

timeHours = timeVec / 3600;

plot(timeHours, powerGen, 'b-', 'LineWidth', 1.5, 'DisplayName', 'Generated');
hold on;
plot(timeHours, powerUsed, 'r-', 'LineWidth', 1.5, 'DisplayName', 'Consumed');

% Power deficit regions
deficit = powerUsed > powerGen;
if any(deficit)
    fill([timeHours(deficit)', fliplr(timeHours(deficit)')], ...
         [powerGen(deficit)', fliplr(powerUsed(deficit)')], ...
         'r', 'FaceAlpha', 0.2, 'EdgeColor', 'none', 'DisplayName', 'Deficit');
end

xlabel('Time (hours)');
ylabel('Power (W)');
title('Power Budget Analysis');
legend('Location', 'best');
grid on;
end
