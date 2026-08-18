function [lat, lon, alt] = sunLLAHist(timeVec)
%SUNLLAHIST Compute sub-solar point latitude, longitude, altitude history
%   [lat, lon, alt] = sunLLAHist(timeVec) computes the sub-solar point
%   for each time in timeVec (seconds from J2000 epoch).

n = length(timeVec);
lat = zeros(n, 1);
lon = zeros(n, 1);
alt = ones(n, 1) * 149597870.7; % 1 AU in km

for i = 1:n
    t = timeVec(i);

    % Julian centuries from J2000
    T = t / (86400 * 36525);

    % Mean longitude of the Sun (degrees)
    L0 = 280.46646 + 36000.76983*T + 0.0003032*T^2;
    L0 = mod(L0, 360);

    % Mean anomaly (degrees)
    M = 357.52911 + 35999.05029*T - 0.0001537*T^2;
    M = mod(M, 360);

    % Equation of center
    C = (1.914602 - 0.004817*T)*sind(M) + ...
        (0.019993 - 0.000101*T)*sind(2*M) + ...
        0.000289*sind(3*M);

    % Sun true longitude
    sunLon = L0 + C;

    % Obliquity of ecliptic
    eps = 23.439291 - 0.0130042*T;

    % Sun declination (latitude)
    lat(i) = asind(sind(eps)*sind(sunLon));

    % Right ascension
    RA = atan2d(cosd(eps)*sind(sunLon), cosd(sunLon));

    % Greenwich Mean Sidereal Time
    GMST = 280.46061837 + 360.98564736629*(t/86400);
    GMST = mod(GMST, 360);

    % Sub-solar longitude
    lon(i) = mod(RA - GMST + 180, 360) - 180;
end
end
