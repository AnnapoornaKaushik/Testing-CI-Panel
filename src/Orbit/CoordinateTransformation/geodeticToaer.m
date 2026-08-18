function [az, el, range] = geodeticToaer(satLat, satLon, satAlt, gsLat, gsLon, gsAlt)
%GEODETICTOAER Convert satellite geodetic coords to azimuth/elevation/range
%   [az, el, range] = geodeticToaer(satLat, satLon, satAlt, gsLat, gsLon, gsAlt)
%   All angles in degrees, altitudes in km.

R_earth = 6378.137; % km

% Convert to radians
satLatR = deg2rad(satLat);
satLonR = deg2rad(satLon);
gsLatR = deg2rad(gsLat);
gsLonR = deg2rad(gsLon);

% Convert to ECEF
satX = (R_earth + satAlt) * cos(satLatR) * cos(satLonR);
satY = (R_earth + satAlt) * cos(satLatR) * sin(satLonR);
satZ = (R_earth + satAlt) * sin(satLatR);

gsX = (R_earth + gsAlt) * cos(gsLatR) * cos(gsLonR);
gsY = (R_earth + gsAlt) * cos(gsLatR) * sin(gsLonR);
gsZ = (R_earth + gsAlt) * sin(gsLatR);

% Difference vector
dx = satX - gsX;
dy = satY - gsY;
dz = satZ - gsZ;

% Range
range = sqrt(dx^2 + dy^2 + dz^2);

% Transform to local ENU
sinLat = sin(gsLatR); cosLat = cos(gsLatR);
sinLon = sin(gsLonR); cosLon = cos(gsLonR);

east  = -sinLon*dx + cosLon*dy;
north = -sinLat*cosLon*dx - sinLat*sinLon*dy + cosLat*dz;
up    =  cosLat*cosLon*dx + cosLat*sinLon*dy + sinLat*dz;

% Azimuth and Elevation
az = atan2d(east, north);
az = mod(az, 360);
el = atan2d(up, sqrt(east^2 + north^2));
end
