classdef SMAtest < matlab.unittest.TestCase
    % Unit tests for semi-major axis calculation

    properties (TestParameter)
        orbit = struct('LEO', struct('alt', 400, 'expected', 6771), ...
                       'MEO', struct('alt', 20200, 'expected', 26571), ...
                       'GEO', struct('alt', 35786, 'expected', 42157));
    end

    methods (Test)
        function testCircularOrbit(testCase, orbit)
            mu = 398600.4418;
            R_earth = 6371;
            r_mag = R_earth + orbit.alt;
            r = [r_mag; 0; 0];
            v = [0; sqrt(mu/r_mag); 0];

            sma = calculateSMA(r, v);
            testCase.verifyEqual(sma, orbit.expected, 'RelTol', 0.01);
        end

        function testEllipticalOrbit(testCase)
            mu = 398600.4418;
            r = [7000; 0; 0];
            v = [0; 8.5; 0]; % Slightly above circular velocity

            sma = calculateSMA(r, v);
            testCase.verifyGreaterThan(sma, 7000);
        end

        function testKnownOrbit(testCase)
            % ISS-like orbit
            mu = 398600.4418;
            a_expected = 6778; % km
            r = [a_expected; 0; 0];
            v = [0; sqrt(mu/a_expected); 0];

            sma = calculateSMA(r, v);
            testCase.verifyEqual(sma, a_expected, 'RelTol', 1e-6);
        end
    end
end
