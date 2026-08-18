%% Workflow 1: Delta-V Calculations and Anomaly Detection
% This workflow demonstrates propellant requirements for orbital maneuvers
% and introduces anomaly detection techniques for trajectory analysis.

%% Initialize orbital parameters
mu = 398600.4418; % Earth gravitational parameter (km^3/s^2)
R_earth = 6371;   % Earth radius (km)

% Initial orbit (LEO)
r1 = R_earth + 400;  % 400 km altitude
% Target orbit (GEO)
r2 = 42164;          % Geostationary orbit radius

%% Calculate Required Delta-V for Hohmann Transfer
dv_required = RequiredDeltaV(r1, r2, mu);
fprintf('Required Delta-V for LEO to GEO: %.3f km/s\n', dv_required);

%% Calculate Available Delta-V
Isp = 320;    % Specific impulse (s) - bipropellant
m0 = 2000;    % Initial mass (kg)
mf = 800;     % Dry mass (kg)

dv_available = AvailableDeltaV(Isp, m0, mf);
fprintf('Available Delta-V: %.3f m/s (%.3f km/s)\n', dv_available, dv_available/1000);

%% Propagate orbit and detect anomalies
r0 = [r1; 0; 0]; % Initial position (km)
v0 = [0; sqrt(mu/r1); 0]; % Circular velocity

% Propagate for one orbit
T = 2*pi*sqrt(r1^3/mu); % Orbital period
dt = 10; % Time step (s)
nSteps = floor(T/dt);

posHistory = zeros(nSteps, 3);
velHistory = zeros(nSteps, 3);
posHistory(1,:) = r0';
velHistory(1,:) = v0';

for i = 2:nSteps
    [pos, vel] = PropSat(posHistory(i-1,:)', velHistory(i-1,:)', dt, mu);
    posHistory(i,:) = pos';
    velHistory(i,:) = vel';
end

%% Anomaly Detection - Gradient Method
% Detect sudden changes in orbital radius
radii = vecnorm(posHistory, 2, 2);
gradient_r = diff(radii);

% Flag anomalies where gradient exceeds threshold
threshold = 3 * std(gradient_r);
anomalies = find(abs(gradient_r) > threshold);

fprintf('Detected %d trajectory anomalies\n', length(anomalies));

%% Visualize results
VisualizeOrbit(posHistory, (1:nSteps)*dt);
title('Workflow 1: LEO Orbit with Anomaly Detection');
