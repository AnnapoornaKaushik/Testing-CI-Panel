function totalPower = PowerUsed(subsystems)
%POWERUSED Calculate total power consumption of satellite subsystems
%   totalPower = PowerUsed(subsystems)
%
%   Input:
%       subsystems - struct array with fields:
%           .name   - subsystem name
%           .power  - power consumption (W)
%           .active - whether subsystem is active (logical)
%
%   Output:
%       totalPower - total power consumption in Watts

if nargin < 1
    % Default subsystem configuration
    subsystems = getDefaultSubsystems();
end

totalPower = 0;
for i = 1:length(subsystems)
    if subsystems(i).active
        totalPower = totalPower + subsystems(i).power;
    end
end
end

function subsystems = getDefaultSubsystems()
    subsystems(1).name = 'ADCS';
    subsystems(1).power = 45;
    subsystems(1).active = true;

    subsystems(2).name = 'Communication';
    subsystems(2).power = 80;
    subsystems(2).active = true;

    subsystems(3).name = 'Payload';
    subsystems(3).power = 120;
    subsystems(3).active = true;

    subsystems(4).name = 'Thermal';
    subsystems(4).power = 35;
    subsystems(4).active = true;

    subsystems(5).name = 'OBC';
    subsystems(5).power = 25;
    subsystems(5).active = true;

    subsystems(6).name = 'Propulsion';
    subsystems(6).power = 60;
    subsystems(6).active = false;
end
