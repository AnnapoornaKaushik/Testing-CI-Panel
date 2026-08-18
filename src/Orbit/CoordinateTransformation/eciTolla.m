function [lat, lon, alt] = eciTolla(posECI, gmst)
%ECITOLLA Convert ECI position to geodetic latitude, longitude, altitude
%   [lat, lon, alt] = eciTolla(posECI, gmst) converts Earth-Centered
%   Inertial position to geodetic coordinates.
%   posECI: [x; y; z] in km
%   gmst: Greenwich Mean Sidereal Time in radians

R_earth = 6378.137; % Equatorial radius (km)
f = 1/298.257223563; % Flattening

% Rotate ECI to ECEF
x_ecef = posECI(1)*cos(gmst) + posECI(2)*sin(gmst);
y_ecef = -posECI(1)*sin(gmst) + posECI(2)*cos(gmst);
z_ecef = posECI(3);

% Geodetic coordinates (iterative method)
lon = atan2d(y_ecef, x_ecef);

p = sqrt(x_ecef^2 + y_ecef^2);
lat = atan2d(z_ecef, p); % Initial estimate

for iter = 1:10
    N = R_earth / sqrt(1 - (2*f - f^2)*sind(lat)^2);
    lat_new = atan2d(z_ecef + (2*f - f^2)*N*sind(lat), p);
    if abs(lat_new - lat) < 1e-10
        break;
    end
    lat = lat_new;
end

alt = p/cosd(lat) - N;
end
