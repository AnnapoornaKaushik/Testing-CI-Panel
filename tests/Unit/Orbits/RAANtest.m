classdef RAANtest < matlab.unittest.TestCase
    % Unit tests for RAAN calculation

    methods (Test)
        function testZeroRAAN(testCase)
            mu = 398600.4418;
            r_mag = 7000;
            v_mag = sqrt(mu/r_mag);
            inc = deg2rad(45);

            r = [r_mag; 0; 0];
            v = [0; v_mag*cos(inc); v_mag*sin(inc)];

            raan = calculateRAAN(r, v);
            testCase.verifyEqual(raan, 0, 'AbsTol', 0.01);
        end

        function testNinetyRAAN(testCase)
            mu = 398600.4418;
            r_mag = 7000;
            v_mag = sqrt(mu/r_mag);

            r = [0; r_mag; 0];
            v = [-v_mag*cos(deg2rad(45)); 0; v_mag*sin(deg2rad(45))];

            raan = calculateRAAN(r, v);
            testCase.verifyEqual(raan, 90, 'AbsTol', 1);
        end

        function testEquatorialUndefined(testCase)
            % Equatorial orbit - RAAN undefined, should return 0
            mu = 398600.4418;
            r = [7000; 0; 0];
            v = [0; sqrt(mu/7000); 0];

            raan = calculateRAAN(r, v);
            testCase.verifyEqual(raan, 0, 'AbsTol', 0.01);
        end
    end
end
