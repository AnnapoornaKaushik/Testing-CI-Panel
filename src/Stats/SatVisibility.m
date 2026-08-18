function visible = SatVisibility(satPos, gsPos, minElevation)
%SATVISIBILITY Determine if satellite is visible from ground station
%   visible = SatVisibility(satPos, gsPos, minElevation)
%
%   Inputs:
%       satPos       - satellite position in ECEF [km]
%       gsPos        - ground station position in ECEF [km]
%       minElevation - minimum elevation angle (degrees, default: 5)
%
%   Output:
%       visible - true if satellite is above minimum elevation

if nargin < 3
    minElevation = 5; % Default minimum elevation
end

% Vector from ground station to satellite
los = satPos - gsPos;
los_mag = norm(los);

% Ground station unit vector (radial direction)
gsUnit = gsPos / norm(gsPos);

% Elevation angle
sinEl = dot(los, gsUnit) / los_mag;
elevation = asind(sinEl);

visible = elevation >= minElevation;
end
