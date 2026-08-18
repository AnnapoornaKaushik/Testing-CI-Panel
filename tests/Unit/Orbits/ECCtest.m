classdef ECCtest < matlab.unittest.TestCase
    % Unit tests for eccentricity calculation

    methods (Test)
        function testCircularOrbit(testCase)
            mu = 398600.4418;
            r = [7000; 0; 0];
            v = [0; sqrt(mu/7000); 0];

            ecc = calculateEccentricity(r, v);
            testCase.verifyEqual(ecc, 0, 'AbsTol', 1e-10);
        end

        function testEllipticalOrbit(testCase)
            mu = 398600.4418;
            r = [7000; 0; 0]; % Perigee
            v = [0; 9.0; 0]; % Above circular velocity

            ecc = calculateEccentricity(r, v);
            testCase.verifyGreaterThan(ecc, 0);
            testCase.verifyLessThan(ecc, 1);
        end

        function testHighlyElliptical(testCase)
            mu = 398600.4418;
            r = [6600; 0; 0]; % Low perigee
            v = [0; 10.5; 0]; % High velocity

            ecc = calculateEccentricity(r, v);
            testCase.verifyGreaterThan(ecc, 0.5);
        end
    end
end
