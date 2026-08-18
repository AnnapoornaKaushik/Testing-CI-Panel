function a_drag = calculate_drag(pos, vel, Cd, A, m)
%CALCULATE_DRAG Compute atmospheric drag acceleration
%   a_drag = calculate_drag(pos, vel, Cd, A, m) computes the drag
%   acceleration vector given position, velocity, drag coefficient Cd,
%   cross-sectional area A (m^2), and satellite mass m (kg).

if nargin < 3
    Cd = 2.2;  % Typical drag coefficient
end
if nargin < 4
    A = 10;    % Cross-sectional area (m^2)
end
if nargin < 5
    m = 500;   % Mass (kg)
end

% Calculate altitude (assuming spherical Earth)
R_earth = 6371; % km
altitude = norm(pos) - R_earth;

% Get atmospheric density
rho = atmospheric_density(altitude);

% Relative velocity (ignoring Earth rotation for simplicity)
v_rel = vel;
v_mag = norm(v_rel);

% Drag acceleration (convert km to m for consistent units)
a_drag = -0.5 * (Cd * A / m) * rho * v_mag * v_rel * 1e3;
end
