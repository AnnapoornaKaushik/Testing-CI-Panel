function [visHistory, contacts] = SatVisibilityHistory(posHistory, gsLat, gsLon, gsAlt, minElev)
%SATVISIBILITYHISTORY Compute satellite visibility history from ground station
%   [visHistory, contacts] = SatVisibilityHistory(posHistory, gsLat, gsLon, gsAlt, minElev)
%
%   Inputs:
%       posHistory - Nx3 satellite position in ECEF [km]
%       gsLat      - ground station latitude (deg)
%       gsLon      - ground station longitude (deg)
%       gsAlt      - ground station altitude (km)
%       minElev    - minimum elevation angle (deg)
%
%   Outputs:
%       visHistory - logical array of visibility at each time step
%       contacts   - struct array of contact windows

if nargin < 5
    minElev = 5;
end

R_earth = 6378.137;

% Ground station ECEF position
gsX = (R_earth + gsAlt) * cosd(gsLat) * cosd(gsLon);
gsY = (R_earth + gsAlt) * cosd(gsLat) * sind(gsLon);
gsZ = (R_earth + gsAlt) * sind(gsLat);
gsPos = [gsX, gsY, gsZ];

n = size(posHistory, 1);
visHistory = false(n, 1);

for i = 1:n
    visHistory(i) = SatVisibility(posHistory(i,:)', gsPos', minElev);
end

% Find contact windows
contacts = [];
inContact = false;
contactStart = 0;
contactIdx = 0;

for i = 1:n
    if visHistory(i) && ~inContact
        inContact = true;
        contactStart = i;
    elseif ~visHistory(i) && inContact
        inContact = false;
        contactIdx = contactIdx + 1;
        contacts(contactIdx).startIdx = contactStart;
        contacts(contactIdx).endIdx = i - 1;
        contacts(contactIdx).duration = i - 1 - contactStart;
    end
end

% Handle case where contact extends to end
if inContact
    contactIdx = contactIdx + 1;
    contacts(contactIdx).startIdx = contactStart;
    contacts(contactIdx).endIdx = n;
    contacts(contactIdx).duration = n - contactStart;
end
end
