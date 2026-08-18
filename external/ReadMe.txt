Anomaly Detection Library
=========================

This external library provides 5 anomaly detection techniques for orbital data:

1. Gradient Method - Detects sudden changes in orbital parameters
2. Moving Average - Identifies deviations from local trends
3. Z-Score Method - Flags statistically significant outliers
4. Isolation Forest - Machine learning approach for anomaly isolation
5. One-Class SVM - Support vector machine for novelty detection

Supported anomaly types:
- Spikes: Sudden jumps in measurement values
- Noise: High-frequency random perturbations
- Drift: Gradual systematic deviation from expected values
- Missing Data: Gaps in the measurement timeline

Usage:
  cd external
  buildtool mex    % Compile MEX files
  buildtool test   % Run anomaly detection tests
