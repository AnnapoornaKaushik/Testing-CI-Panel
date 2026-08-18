%% Workflow 2: Atmospheric Drag and Power Generation (Monte Carlo)
% Simulates satellite orbit accounting for atmospheric drag,
% visualizes the path with time-based color coding, and evaluates
% power generation through Monte Carlo analysis.

%% Initialize parameters
mu = 398600.4418;
R_earth = 6371;
altitude = 350; % km (ISS-like orbit)
r0 = [R_earth + altitude; 0; 0];
v0 = [0; sqrt(mu/norm(r0)); 0];

% Satellite parameters
Cd = 2.2;       % Drag coefficient
A = 15;         % Cross-sectional area (m^2)
m = 420;        % Mass (kg)
panelArea = 8;  % Solar panel area (m^2)
efficiency = 0.28; % Solar cell efficiency

%% Propagate with atmospheric drag
T = 2*pi*sqrt(norm(r0)^3/mu);
nOrbits = 5;
dt = 30; % seconds
nSteps = floor(nOrbits*T/dt);

posHistory = zeros(nSteps, 3);
velHistory = zeros(nSteps, 3);
posHistory(1,:) = r0';
velHistory(1,:) = v0';

for i = 2:nSteps
    pos = posHistory(i-1,:)';
    vel = velHistory(i-1,:)';

    % Two-body acceleration
    r_mag = norm(pos);
    a_grav = -mu/r_mag^3 * pos;

    % Drag acceleration
    a_drag = calculate_drag(pos, vel, Cd, A, m);

    % Update (simple Euler)
    vel_new = vel + (a_grav + a_drag)*dt;
    pos_new = pos + vel_new*dt;

    posHistory(i,:) = pos_new';
    velHistory(i,:) = vel_new';
end

%% Power Generation Monte Carlo Analysis
nMC = 1000;
powerResults = zeros(nMC, 1);

for mc = 1:nMC
    % Vary parameters within uncertainty bounds
    eff_var = efficiency * (1 + 0.05*randn);
    area_var = panelArea * (1 + 0.02*randn);

    % Random sun visibility (based on orbit fraction)
    sunFraction = 0.6 + 0.1*randn;
    sunFraction = max(0, min(1, sunFraction));

    powerResults(mc) = PowerGenerated(area_var, eff_var, true) * sunFraction;
end

%% Display results
fprintf('Orbit decay after %d orbits: %.2f km\n', nOrbits, ...
    norm(posHistory(1,:)) - norm(posHistory(end,:)));
fprintf('Power Generation (Monte Carlo):\n');
fprintf('  Mean: %.1f W\n', mean(powerResults));
fprintf('  Std:  %.1f W\n', std(powerResults));
fprintf('  Min:  %.1f W\n', min(powerResults));
fprintf('  Max:  %.1f W\n', max(powerResults));

%% Visualize
VisualizeOrbit(posHistory, (1:nSteps)*dt);
title('Workflow 2: LEO Orbit with Atmospheric Drag');
