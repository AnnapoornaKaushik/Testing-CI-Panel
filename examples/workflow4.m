%% Workflow 4: Comprehensive Satellite Operations
% Integrates anomaly detection, attitude control, visibility assessment,
% and communication link evaluation in a unified simulation.

%% Mission parameters
mu = 398600.4418;
R_earth = 6371;
altitude = 600; % km
inc = 51.6;     % Inclination (degrees) - ISS-like

% Initial state
r_mag = R_earth + altitude;
v_mag = sqrt(mu/r_mag);
r0 = [r_mag*cosd(0); r_mag*sind(0)*cosd(inc); r_mag*sind(0)*sind(inc)];
v0 = [-v_mag*sind(0); v_mag*cosd(0)*cosd(inc); v_mag*cosd(0)*sind(inc)];

% Ground station (Kennedy Space Center)
gsLat = 28.5;
gsLon = -80.6;
gsAlt = 0;

%% Simulation setup
T = 2*pi*sqrt(r_mag^3/mu);
nOrbits = 3;
dt = 60;
nSteps = floor(nOrbits*T/dt);
timeVec = (0:nSteps-1)*dt;

%% Propagate and compute all subsystems
posHistory = zeros(nSteps, 3);
velHistory = zeros(nSteps, 3);
powerGen = zeros(nSteps, 1);
powerCons = zeros(nSteps, 1);
sunVis = false(nSteps, 1);
gsVisible = false(nSteps, 1);
snrHistory = zeros(nSteps, 1);

posHistory(1,:) = r0';
velHistory(1,:) = v0';

% Sun position (simplified - assume fixed direction)
sunDir = [1; 0; 0] * 149597870.7; % 1 AU in x-direction

% Satellite parameters
panelArea = 12;
efficiency = 0.30;

for i = 1:nSteps
    if i > 1
        [pos, vel] = PropSat(posHistory(i-1,:)', velHistory(i-1,:)', dt, mu);
        posHistory(i,:) = pos';
        velHistory(i,:) = vel';
    end

    pos = posHistory(i,:)';

    % Sun visibility
    sunVis(i) = VisibleToSun(pos, sunDir);

    % Power generation
    powerGen(i) = PowerGenerated(panelArea, efficiency, sunVis(i));

    % Power consumption
    powerCons(i) = PowerUsed();

    % Ground station visibility
    gsVisible(i) = SatVisibility(pos, ...
        [(R_earth+gsAlt)*cosd(gsLat)*cosd(gsLon); ...
         (R_earth+gsAlt)*cosd(gsLat)*sind(gsLon); ...
         (R_earth+gsAlt)*sind(gsLat)], 10);

    % Communication link (when visible)
    if gsVisible(i)
        range = norm(pos - [(R_earth+gsAlt)*cosd(gsLat)*cosd(gsLon); ...
                            (R_earth+gsAlt)*cosd(gsLat)*sind(gsLon); ...
                            (R_earth+gsAlt)*sind(gsLat)]);
        snrHistory(i) = findSignalToNoise(5, 6, 35, 0.125, range, 290, 1e6);
    end
end

%% Attitude Control Assessment
currentQ = [0 0 0 1]; % Initial quaternion (identity)
[nadirQ, ~] = calculateNadirOrientation(posHistory(1,:)', velHistory(1,:)');
omega = [0.001, 0.002, -0.001]; % Initial angular velocity

[torque, ~] = attitudeControl(currentQ, nadirQ, omega);
fprintf('Initial control torque: [%.4f, %.4f, %.4f] Nm\n', torque);

%% Anomaly Detection
radii = vecnorm(posHistory, 2, 2);
gradient_r = diff(radii);
threshold = 3 * std(gradient_r);
anomalies = find(abs(gradient_r) > threshold);

%% Results Summary
fprintf('\n=== Mission Summary ===\n');
fprintf('Duration: %.1f hours (%.1f orbits)\n', timeVec(end)/3600, nOrbits);
fprintf('Sun visibility: %.1f%%\n', 100*mean(sunVis));
fprintf('Ground station contacts: %d passes\n', sum(diff([0; gsVisible; 0]) == 1));
fprintf('Mean power generated: %.1f W\n', mean(powerGen(sunVis)));
fprintf('Mean power consumed: %.1f W\n', mean(powerCons));
fprintf('Mean SNR (during contact): %.1f dB\n', mean(snrHistory(gsVisible)));
fprintf('Trajectory anomalies detected: %d\n', length(anomalies));

%% Visualize
figure;
subplot(2,2,1);
VisualizeOrbit(posHistory, timeVec);
title('Orbit');

subplot(2,2,2);
plot(timeVec/3600, powerGen, 'b', timeVec/3600, powerCons, 'r');
legend('Generated', 'Consumed');
xlabel('Time (hr)'); ylabel('Power (W)');
title('Power Budget');

subplot(2,2,3);
plot(timeVec/3600, gsVisible);
xlabel('Time (hr)'); ylabel('Visible');
title('Ground Station Visibility');

subplot(2,2,4);
plot(timeVec/3600, snrHistory);
xlabel('Time (hr)'); ylabel('SNR (dB)');
title('Communication Link');

sgtitle('Workflow 4: Comprehensive Satellite Operations');
