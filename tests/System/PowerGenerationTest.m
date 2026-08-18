classdef PowerGenerationTest < matlab.unittest.TestCase
    % System tests for power generation subsystem

    methods (Test)
        function testPowerBudgetPositive(testCase)
            % In sunlight, generated power should exceed consumption
            panelArea = 12;
            efficiency = 0.28;

            generated = PowerGenerated(panelArea, efficiency, true);
            consumed = PowerUsed();

            testCase.verifyGreaterThan(generated, consumed);
        end

        function testEclipsePowerDeficit(testCase)
            % In eclipse, no power generated
            generated = PowerGenerated(12, 0.28, false);
            consumed = PowerUsed();

            testCase.verifyEqual(generated, 0);
            testCase.verifyGreaterThan(consumed, 0);
        end

        function testSunVisibilityToggle(testCase)
            % Verify power transitions between sun/eclipse
            mu = 398600.4418;
            R_earth = 6371;
            r_mag = R_earth + 400;
            sunDir = [149597870.7; 0; 0];

            % Satellite on sun side
            posSun = [r_mag; 0; 0];
            testCase.verifyTrue(VisibleToSun(posSun, sunDir));

            % Satellite in shadow
            posEclipse = [-r_mag; 0; 0];
            testCase.verifyFalse(VisibleToSun(posEclipse, sunDir));
        end
    end
end
