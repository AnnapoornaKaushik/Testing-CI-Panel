function dv = RequiredDeltaV(r1, r2, mu)
%REQUIREDDELTAV Calculate delta-V required for Hohmann transfer
%   dv = RequiredDeltaV(r1, r2, mu)
%
%   Inputs:
%       r1 - initial circular orbit radius (km)
%       r2 - final circular orbit radius (km)
%       mu - gravitational parameter (km^3/s^2) (default: Earth)
%
%   Output:
%       dv - total delta-V required (km/s)

if nargin < 3
    mu = 398600.4418; % Earth
end

% Transfer orbit semi-major axis
a_transfer = (r1 + r2) / 2;

% Velocities in initial orbit
v1_circular = sqrt(mu / r1);
v1_transfer = sqrt(mu * (2/r1 - 1/a_transfer));

% Velocities in final orbit
v2_circular = sqrt(mu / r2);
v2_transfer = sqrt(mu * (2/r2 - 1/a_transfer));

% Delta-V for each burn
dv1 = abs(v1_transfer - v1_circular);
dv2 = abs(v2_circular - v2_transfer);

% Total delta-V
dv = dv1 + dv2;
end
