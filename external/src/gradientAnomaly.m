function [anomalies, scores] = gradientAnomaly(data, threshold)
%GRADIENTANOMALY Detect anomalies using gradient method
%   [anomalies, scores] = gradientAnomaly(data, threshold)
%
%   Inputs:
%       data      - time series data vector
%       threshold - detection threshold in standard deviations (default: 3)
%
%   Outputs:
%       anomalies - indices of detected anomalies
%       scores    - anomaly scores for each point

if nargin < 2
    threshold = 3;
end

gradient_data = diff(data);
mu = mean(gradient_data);
sigma = std(gradient_data);

scores = abs(gradient_data - mu) / sigma;
anomalies = find(scores > threshold);
end
