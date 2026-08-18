function SNR = findSignalToNoise(Pt, Gt, Gr, lambda, R, Ts, B, losses)
%FINDSIGNALTONOISE Calculate link signal-to-noise ratio
%   SNR = findSignalToNoise(Pt, Gt, Gr, lambda, R, Ts, B, losses)
%
%   Inputs:
%       Pt     - transmit power (W)
%       Gt     - transmit antenna gain (dBi)
%       Gr     - receive antenna gain (dBi)
%       lambda - wavelength (m)
%       R      - range (km)
%       Ts     - system noise temperature (K)
%       B      - bandwidth (Hz)
%       losses - additional losses (dB)
%
%   Output:
%       SNR - signal-to-noise ratio (dB)

if nargin < 8
    losses = 3; % Default additional losses (dB)
end

k = 1.380649e-23; % Boltzmann constant (J/K)

% Convert range to meters
R_m = R * 1000;

% Free space path loss (dB)
FSPL = 20*log10(4*pi*R_m/lambda);

% Received power (dBW)
Pr_dB = 10*log10(Pt) + Gt + Gr - FSPL - losses;

% Noise power (dBW)
Pn_dB = 10*log10(k * Ts * B);

% SNR
SNR = Pr_dB - Pn_dB;
end
