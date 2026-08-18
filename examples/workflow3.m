%% Workflow 3: Extended Orbital Simulation with Lunar Effects
% Extended orbital simulation incorporating lunar gravitational effects
% and tracking how orbital elements evolve throughout the mission.

%% Initialize parameters
mu_earth = 398600.4418;
R_earth = 6371;

% High Earth Orbit (to feel lunar perturbation)
altitude = 35000; % km
r0 = [R_earth + altitude; 0; 0];
v_circ = sqrt(mu_earth/norm(r0));
v0 = [0; v_circ; 0];

%% Propagate orbit with lunar perturbation
T = 2*pi*sqrt(norm(r0)^3/mu_earth);
nOrbits = 20;
dt = 300; % 5 minute steps
nSteps = floor(nOrbits*T/dt);
timeVec = (0:nSteps-1)*dt;

posHistory = zeros(nSteps, 3);
velHistory = zeros(nSteps, 3);
elements = struct('a', zeros(nSteps,1), 'e', zeros(nSteps,1), ...
                  'i', zeros(nSteps,1), 'RAAN', zeros(nSteps,1), ...
                  'omega', zeros(nSteps,1), 'nu', zeros(nSteps,1));

posHistory(1,:) = r0';
velHistory(1,:) = v0';
elem0 = findOrbitalElements(r0, v0, mu_earth);
elements.a(1) = elem0.a;
elements.e(1) = elem0.e;
elements.i(1) = elem0.i;
elements.RAAN(1) = elem0.RAAN;
elements.omega(1) = elem0.omega;
elements.nu(1) = elem0.nu;

for i = 2:nSteps
    pos = posHistory(i-1,:)';
    vel = velHistory(i-1,:)';
    t = timeVec(i);

    % Earth gravity
    r_mag = norm(pos);
    a_earth = -mu_earth/r_mag^3 * pos;

    % Lunar gravity perturbation
    [moonPos, ~] = SyncMoon(t);
    r_moon = moonPos - pos;
    mu_moon = 4902.8;
    a_moon = mu_moon * (r_moon/norm(r_moon)^3 - moonPos/norm(moonPos)^3);

    % Total acceleration
    a_total = a_earth + a_moon;

    % RK4-style update (simplified)
    vel_new = vel + a_total*dt;
    pos_new = pos + vel_new*dt;

    posHistory(i,:) = pos_new';
    velHistory(i,:) = vel_new';

    % Compute orbital elements
    elem = findOrbitalElements(pos_new, vel_new, mu_earth);
    elements.a(i) = elem.a;
    elements.e(i) = elem.e;
    elements.i(i) = elem.i;
    elements.RAAN(i) = elem.RAAN;
    elements.omega(i) = elem.omega;
    elements.nu(i) = elem.nu;
end

%% Plot orbital element evolution
figure('Name', 'Orbital Element Evolution');

subplot(3,2,1);
plot(timeVec/86400, elements.a);
xlabel('Time (days)'); ylabel('a (km)');
title('Semi-Major Axis');

subplot(3,2,2);
plot(timeVec/86400, elements.e);
xlabel('Time (days)'); ylabel('e');
title('Eccentricity');

subplot(3,2,3);
plot(timeVec/86400, elements.i);
xlabel('Time (days)'); ylabel('i (deg)');
title('Inclination');

subplot(3,2,4);
plot(timeVec/86400, elements.RAAN);
xlabel('Time (days)'); ylabel('\Omega (deg)');
title('RAAN');

subplot(3,2,5);
plot(timeVec/86400, elements.omega);
xlabel('Time (days)'); ylabel('\omega (deg)');
title('Argument of Perigee');

subplot(3,2,6);
plot(timeVec/86400, elements.nu);
xlabel('Time (days)'); ylabel('\nu (deg)');
title('True Anomaly');

sgtitle('Workflow 3: Orbital Element Evolution with Lunar Perturbations');

%% Summary
fprintf('Simulation duration: %.1f days\n', timeVec(end)/86400);
fprintf('SMA change: %.2f km\n', elements.a(end) - elements.a(1));
fprintf('Eccentricity change: %.6f\n', elements.e(end) - elements.e(1));
fprintf('Inclination change: %.4f deg\n', elements.i(end) - elements.i(1));
