classdef TAtest < matlab.unittest.TestCase
    % Unit tests for True Anomaly calculation

    methods (Test)
        function testAtPerigee(testCase)
            % At perigee, true anomaly = 0
            mu = 398600.4418;
            a = 8000;
            e = 0.1;
            r_perigee = a*(1-e);

            r = [r_perigee; 0; 0];
            % Velocity at perigee (perpendicular to radius)
            v_perigee = sqrt(mu*(2/r_perigee - 1/a));
            v = [0; v_perigee; 0];

            ta = calculateTA(r, v);
            testCase.verifyEqual(ta, 0, 'AbsTol', 0.1);
        end

        function testAtApogee(testCase)
            % At apogee, true anomaly = 180
            mu = 398600.4418;
            a = 8000;
            e = 0.1;
            r_apogee = a*(1+e);

            r = [-r_apogee; 0; 0];
            v_apogee = sqrt(mu*(2/r_apogee - 1/a));
            v = [0; -v_apogee; 0];

            ta = calculateTA(r, v);
            testCase.verifyEqual(ta, 180, 'AbsTol', 1);
        end

        function testTARange(testCase)
            mu = 398600.4418;
            r = [7000; 1000; 500];
            v = [-1; 7; 1];

            ta = calculateTA(r, v);
            testCase.verifyGreaterThanOrEqual(ta, 0);
            testCase.verifyLessThanOrEqual(ta, 360);
        end
    end
end
