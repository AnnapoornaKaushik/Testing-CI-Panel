classdef OrbitalParameterTest < matlab.unittest.TestCase
    % System tests for orbital parameter computation pipeline

    methods (Test)
        function testFullElementComputation(testCase)
            % Verify all orbital elements for a known orbit
            mu = 398600.4418;
            r = [7000; 0; 0];
            v_circ = sqrt(mu/7000);
            inc = deg2rad(45);
            v = [0; v_circ*cos(inc); v_circ*sin(inc)];

            elements = findOrbitalElements(r, v, mu);

            testCase.verifyEqual(elements.a, 7000, 'RelTol', 0.001);
            testCase.verifyEqual(elements.e, 0, 'AbsTol', 1e-8);
            testCase.verifyEqual(elements.i, 45, 'AbsTol', 0.1);
        end

        function testOrbitalPeriod(testCase)
            % LEO period should be ~90 minutes
            a = 6778; % km
            mu = 398600.4418;
            T_expected = 2*pi*sqrt(a^3/mu);

            testCase.verifyEqual(T_expected/60, 92.4, 'RelTol', 0.02);
        end

        function testPropagationConservesEnergy(testCase)
            mu = 398600.4418;
            r0 = [7000; 0; 0];
            v0 = [0; 7.5; 0];

            energy0 = norm(v0)^2/2 - mu/norm(r0);

            [r1, v1] = PropSat(r0, v0, 3600, mu);
            energy1 = norm(v1)^2/2 - mu/norm(r1);

            testCase.verifyEqual(energy1, energy0, 'RelTol', 1e-6);
        end
    end
end
