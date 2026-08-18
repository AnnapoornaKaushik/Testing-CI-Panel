function [anomalies, scores] = movingAverageAnomaly(data, windowSize, threshold)
%MOVINGAVERAGEANOMALY Detect anomalies using moving average deviation
%   [anomalies, scores] = movingAverageAnomaly(data, windowSize, threshold)

if nargin < 2, windowSize = 10; end
if nargin < 3, threshold = 3; end

n = length(data);
movAvg = movmean(data, windowSize);
deviation = abs(data - movAvg);
sigma = std(deviation);

scores = deviation / sigma;
anomalies = find(scores > threshold);
end
