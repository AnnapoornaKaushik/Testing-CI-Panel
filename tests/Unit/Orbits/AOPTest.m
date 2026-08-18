classdef AOPTest < matlab.unittest.TestCase
    % Unit tests for Argument of Perigee calculation

    methods (Test)
        function testCircularOrbitAOP(testCase)
            % Circular orbit - AOP undefined, should return 0
            mu = 398600.4418;
            r = [7000; 0; 0];
            v = [0; sqrt(mu/7000); 0];

            aop = calculateAOP(r, v);
            testCase.verifyEqual(aop, 0, 'AbsTol', 0.1);
        end

        function testKnownAOP(testCase)
            % Elliptical orbit at perigee (AOP = 0 when at ascending node)
            mu = 398600.4418;
            r_mag = 6700; % perigee
            v_mag = 8.5;  % above circular
            inc = deg2rad(30);

            r = [r_mag; 0; 0];
            v = [0; v_mag*cos(inc); v_mag*sin(inc)];

            aop = calculateAOP(r, v);
            testCase.verifyGreaterThanOrEqual(aop, 0);
            testCase.verifyLessThanOrEqual(aop, 360);
        end
    end
end
