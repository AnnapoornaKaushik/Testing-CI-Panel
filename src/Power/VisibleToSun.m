function visible = VisibleToSun(satPos, sunPos)
%VISIBLETOSUN Determine if satellite is illuminated by the Sun
%   visible = VisibleToSun(satPos, sunPos)
%   Checks if the satellite is in Earth's shadow (eclipse).
%
%   Inputs:
%       satPos - satellite position in ECI [km]
%       sunPos - Sun position in ECI [km]
%
%   Output:
%       visible - true if satellite is illuminated, false if in eclipse

R_earth = 6371; % Earth radius (km)

% Vector from satellite to Sun
sat2sun = sunPos - satPos;
sat2sun_mag = norm(sat2sun);

% Unit vector from satellite to Sun
uSat2Sun = sat2sun / sat2sun_mag;

% Project satellite position onto satellite-to-sun direction
projection = dot(satPos, uSat2Sun);

if projection > 0
    % Satellite is between Earth and Sun (dayside)
    visible = true;
else
    % Check if satellite is in Earth's shadow cone
    perpDist = norm(satPos - projection * uSat2Sun);
    if perpDist < R_earth
        visible = false;
    else
        visible = true;
    end
end
end
