function dv = AvailableDeltaV(Isp, m0, mf)
%AVAILABLEDELTAV Calculate available delta-V using the Tsiolkovsky equation
%   dv = AvailableDeltaV(Isp, m0, mf)
%
%   Inputs:
%       Isp - specific impulse (seconds)
%       m0  - initial mass including propellant (kg)
%       mf  - final mass after burn (dry mass) (kg)
%
%   Output:
%       dv - available delta-V (m/s)

g0 = 9.80665; % Standard gravity (m/s^2)

if mf >= m0
    error('Final mass must be less than initial mass');
end

if mf <= 0
    error('Final mass must be positive');
end

dv = Isp * g0 * log(m0 / mf);
end
