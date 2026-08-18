function elements = findOrbitalElements(r, v, mu)
%FINDORBITALELEMENTS Compute all classical orbital elements from state vector
%   elements = findOrbitalElements(r, v, mu)
%
%   Inputs:
%       r  - position vector [km]
%       v  - velocity vector [km/s]
%       mu - gravitational parameter [km^3/s^2] (default: Earth)
%
%   Output:
%       elements - struct with fields: a, e, i, RAAN, omega, nu

if nargin < 3
    mu = 398600.4418;
end

r_mag = norm(r);
v_mag = norm(v);

% Angular momentum
h = cross(r, v);
h_mag = norm(h);

% Node vector
K = [0; 0; 1];
n = cross(K, h);
n_mag = norm(n);

% Eccentricity vector
e_vec = ((v_mag^2 - mu/r_mag)*r - dot(r,v)*v) / mu;
e_mag = norm(e_vec);

% Semi-major axis
energy = v_mag^2/2 - mu/r_mag;
a = -mu / (2*energy);

% Inclination
inc = acosd(h(3)/h_mag);

% RAAN
if n_mag > 1e-10
    RAAN = acosd(n(1)/n_mag);
    if n(2) < 0
        RAAN = 360 - RAAN;
    end
else
    RAAN = 0;
end

% Argument of perigee
if n_mag > 1e-10 && e_mag > 1e-10
    omega = acosd(dot(n, e_vec)/(n_mag*e_mag));
    if e_vec(3) < 0
        omega = 360 - omega;
    end
else
    omega = 0;
end

% True anomaly
if e_mag > 1e-10
    nu = acosd(dot(e_vec, r)/(e_mag*r_mag));
    if dot(r, v) < 0
        nu = 360 - nu;
    end
else
    nu = 0;
end

elements.a = a;
elements.e = e_mag;
elements.i = inc;
elements.RAAN = RAAN;
elements.omega = omega;
elements.nu = nu;
end
