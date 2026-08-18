function [nadirQ, nadirDir] = calculateNadirOrientation(posECI, velECI)
%CALCULATENADIRORIENTATION Compute nadir-pointing orientation
%   [nadirQ, nadirDir] = calculateNadirOrientation(posECI, velECI)
%   Computes the quaternion for nadir-pointing attitude.
%
%   Inputs:
%       posECI - satellite position in ECI [km]
%       velECI - satellite velocity in ECI [km/s]
%
%   Outputs:
%       nadirQ   - quaternion for nadir-pointing [q1 q2 q3 q4]
%       nadirDir - nadir direction unit vector

% Nadir direction (opposite to position)
nadirDir = -posECI / norm(posECI);

% Velocity direction for along-track
vDir = velECI / norm(velECI);

% Cross-track (completes right-hand frame)
crossTrack = cross(nadirDir, vDir);
crossTrack = crossTrack / norm(crossTrack);

% Recompute along-track to ensure orthogonality
alongTrack = cross(crossTrack, nadirDir);
alongTrack = alongTrack / norm(alongTrack);

% Rotation matrix (body to ECI)
R = [alongTrack(:), crossTrack(:), nadirDir(:)];

% Convert rotation matrix to quaternion
nadirQ = rotm2quat(R);
end

function q = rotm2quat(R)
%ROTM2QUAT Convert rotation matrix to quaternion
    tr = trace(R);
    if tr > 0
        s = 0.5 / sqrt(tr + 1);
        q(4) = 0.25 / s;
        q(1) = (R(3,2) - R(2,3)) * s;
        q(2) = (R(1,3) - R(3,1)) * s;
        q(3) = (R(2,1) - R(1,2)) * s;
    else
        if R(1,1) > R(2,2) && R(1,1) > R(3,3)
            s = 2 * sqrt(1 + R(1,1) - R(2,2) - R(3,3));
            q(4) = (R(3,2) - R(2,3)) / s;
            q(1) = 0.25 * s;
            q(2) = (R(1,2) + R(2,1)) / s;
            q(3) = (R(1,3) + R(3,1)) / s;
        elseif R(2,2) > R(3,3)
            s = 2 * sqrt(1 + R(2,2) - R(1,1) - R(3,3));
            q(4) = (R(1,3) - R(3,1)) / s;
            q(1) = (R(1,2) + R(2,1)) / s;
            q(2) = 0.25 * s;
            q(3) = (R(2,3) + R(3,2)) / s;
        else
            s = 2 * sqrt(1 + R(3,3) - R(1,1) - R(2,2));
            q(4) = (R(2,1) - R(1,2)) / s;
            q(1) = (R(1,3) + R(3,1)) / s;
            q(2) = (R(2,3) + R(3,2)) / s;
            q(3) = 0.25 * s;
        end
    end
    q = q / norm(q);
end
