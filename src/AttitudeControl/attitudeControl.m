function [torque, quaternion] = attitudeControl(currentQ, targetQ, omega, I_sat)
%ATTITUDECONTROL Compute control torque for satellite attitude control
%   [torque, quaternion] = attitudeControl(currentQ, targetQ, omega, I_sat)
%
%   Inputs:
%       currentQ - current quaternion [q1 q2 q3 q4]
%       targetQ  - target quaternion [q1 q2 q3 q4]
%       omega    - angular velocity [wx wy wz] (rad/s)
%       I_sat    - moment of inertia matrix (3x3)
%
%   Outputs:
%       torque     - control torque vector [Tx Ty Tz] (Nm)
%       quaternion - updated quaternion after control

if nargin < 4
    I_sat = diag([100, 120, 80]); % Default MOI (kg*m^2)
end

% PD controller gains
Kp = 0.5;
Kd = 2.0;

% Quaternion error
qError = quaternionMultiply(quaternionConjugate(currentQ), targetQ);

% Ensure short rotation path
if qError(4) < 0
    qError = -qError;
end

% Control torque (PD law)
torque = Kp * I_sat * qError(1:3)' - Kd * I_sat * omega';
torque = torque';

% Update quaternion (simple Euler integration with dt=1s)
dt = 1;
omegaQ = [0, omega(3), -omega(2), omega(1);
          -omega(3), 0, omega(1), omega(2);
          omega(2), -omega(1), 0, omega(3);
          -omega(1), -omega(2), -omega(3), 0];
dq = 0.5 * omegaQ * currentQ';
quaternion = currentQ + dt * dq';
quaternion = quaternion / norm(quaternion);
end

function qConj = quaternionConjugate(q)
    qConj = [-q(1), -q(2), -q(3), q(4)];
end

function qProd = quaternionMultiply(q1, q2)
    qProd(1) = q1(4)*q2(1) + q1(1)*q2(4) + q1(2)*q2(3) - q1(3)*q2(2);
    qProd(2) = q1(4)*q2(2) - q1(1)*q2(3) + q1(2)*q2(4) + q1(3)*q2(1);
    qProd(3) = q1(4)*q2(3) + q1(1)*q2(2) - q1(2)*q2(1) + q1(3)*q2(4);
    qProd(4) = q1(4)*q2(4) - q1(1)*q2(1) - q1(2)*q2(2) - q1(3)*q2(3);
end
