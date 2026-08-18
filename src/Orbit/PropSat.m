function [pos, vel] = PropSat(r0, v0, dt, mu)
%PROPSAT Propagate satellite position using two-body dynamics
%   [pos, vel] = PropSat(r0, v0, dt, mu) propagates the satellite from
%   initial position r0 and velocity v0 over time step dt using gravitational
%   parameter mu.

if nargin < 4
    mu = 398600.4418; % Earth gravitational parameter (km^3/s^2)
end

r0_mag = norm(r0);
v0_mag = norm(v0);

% Specific orbital energy
energy = v0_mag^2/2 - mu/r0_mag;

% Semi-major axis
a = -mu/(2*energy);

% Angular momentum
h = cross(r0, v0);
h_mag = norm(h);

% Solve Kepler's equation using Newton-Raphson
n = sqrt(mu/a^3);
M = n * dt;
E = M; % Initial guess
for i = 1:100
    dE = (E - sin(E)*(1 - r0_mag/a) - M) / (1 - cos(E)*(1 - r0_mag/a));
    E = E - dE;
    if abs(dE) < 1e-12
        break;
    end
end

% Lagrange coefficients
cosE = cos(E);
sinE = sin(E);
f = 1 - a/r0_mag * (1 - cosE);
g = dt - sqrt(a^3/mu) * (E - sinE);

pos = f*r0 + g*v0;
r_mag = norm(pos);

fdot = -sqrt(mu*a)/(r_mag*r0_mag) * sinE;
gdot = 1 - a/r_mag * (1 - cosE);

vel = fdot*r0 + gdot*v0;
end
