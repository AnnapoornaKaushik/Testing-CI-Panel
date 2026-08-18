function [moonPos, moonVel] = SyncMoon(t, epoch)
%SYNCMOON Calculate Moon position and velocity at time t
%   [moonPos, moonVel] = SyncMoon(t, epoch) returns the Moon's position
%   and velocity vectors in ECI frame at time t seconds from epoch.

if nargin < 2
    epoch = 0;
end

% Moon orbital parameters
a_moon = 384400; % Semi-major axis (km)
e_moon = 0.0549; % Eccentricity
i_moon = 5.145;  % Inclination (deg)
mu_moon = 4902.8; % Moon gravitational parameter (km^3/s^2)
T_moon = 2360591.5; % Orbital period (s)

% Mean motion
n = 2*pi/T_moon;
M = n * (t - epoch);

% Solve Kepler's equation
E = M;
for iter = 1:50
    E = E - (E - e_moon*sin(E) - M)/(1 - e_moon*cos(E));
end

% True anomaly
nu = 2*atan2(sqrt(1+e_moon)*sin(E/2), sqrt(1-e_moon)*cos(E/2));

% Distance
r = a_moon * (1 - e_moon*cos(E));

% Position in orbital plane
x_orb = r * cos(nu);
y_orb = r * sin(nu);

% Velocity in orbital plane
p = a_moon*(1 - e_moon^2);
vx_orb = -sqrt(398600.4418/p) * sin(nu);
vy_orb = sqrt(398600.4418/p) * (e_moon + cos(nu));

% Rotate to ECI (simplified - using inclination only)
inc = deg2rad(i_moon);
moonPos = [x_orb; y_orb*cos(inc); y_orb*sin(inc)];
moonVel = [vx_orb; vy_orb*cos(inc); vy_orb*sin(inc)];
end
