classdef CommunicationTest < matlab.unittest.TestCase
    % System tests for communication link analysis

    methods (Test)
        function testSNRPositiveAtShortRange(testCase)
            % Close satellite should have positive SNR
            Pt = 5;       % 5W transmit
            Gt = 6;       % dBi
            Gr = 35;      % dBi
            lambda = 0.125; % S-band
            R = 500;      % 500 km
            Ts = 290;     % K
            B = 1e6;      % 1 MHz

            snr = findSignalToNoise(Pt, Gt, Gr, lambda, R, Ts, B);
            testCase.verifyGreaterThan(snr, 0);
        end

        function testSNRDecreasesWithRange(testCase)
            Pt = 5; Gt = 6; Gr = 35;
            lambda = 0.125; Ts = 290; B = 1e6;

            snr_near = findSignalToNoise(Pt, Gt, Gr, lambda, 500, Ts, B);
            snr_far = findSignalToNoise(Pt, Gt, Gr, lambda, 2000, Ts, B);

            testCase.verifyGreaterThan(snr_near, snr_far);
        end

        function testHigherPowerBetterSNR(testCase)
            Gt = 6; Gr = 35; lambda = 0.125;
            R = 1000; Ts = 290; B = 1e6;

            snr_low = findSignalToNoise(1, Gt, Gr, lambda, R, Ts, B);
            snr_high = findSignalToNoise(10, Gt, Gr, lambda, R, Ts, B);

            testCase.verifyGreaterThan(snr_high, snr_low);
        end
    end
end
