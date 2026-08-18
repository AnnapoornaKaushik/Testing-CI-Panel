classdef INCtest < matlab.unittest.TestCase
    % Unit tests for inclination calculation

    methods (Test)
        function testEquatorialOrbit(testCase)
            mu = 398600.4418;
            r = [7000; 0; 0];
            v = [0; sqrt(mu/7000); 0];

            inc = calculateInc(r, v);
            testCase.verifyEqual(inc, 0, 'AbsTol', 1e-10);
        end

        function testPolarOrbit(testCase)
            mu = 398600.4418;
            r = [7000; 0; 0];
            v = [0; 0; sqrt(mu/7000)];

            inc = calculateInc(r, v);
            testCase.verifyEqual(inc, 90, 'AbsTol', 0.01);
        end

        function testISSOrbit(testCase)
            % ISS inclination ~51.6 degrees
            mu = 398600.4418;
            r_mag = 6778;
            v_mag = sqrt(mu/r_mag);
            inc_rad = deg2rad(51.6);

            r = [r_mag; 0; 0];
            v = [0; v_mag*cos(inc_rad); v_mag*sin(inc_rad)];

            inc = calculateInc(r, v);
            testCase.verifyEqual(inc, 51.6, 'AbsTol', 0.1);
        end
    end
end
