classdef PowerGeneratedTest < matlab.unittest.TestCase
    % Unit tests for PowerGenerated function

    methods (Test)
        function testSunVisible(testCase)
            power = PowerGenerated(10, 0.3, true);
            testCase.verifyGreaterThan(power, 0);
        end

        function testSunNotVisible(testCase)
            power = PowerGenerated(10, 0.3, false);
            testCase.verifyEqual(power, 0);
        end

        function testLargerPanelMorePower(testCase)
            power1 = PowerGenerated(5, 0.3, true);
            power2 = PowerGenerated(10, 0.3, true);
            testCase.verifyGreaterThan(power2, power1);
        end

        function testHigherEfficiencyMorePower(testCase)
            power1 = PowerGenerated(10, 0.2, true);
            power2 = PowerGenerated(10, 0.3, true);
            testCase.verifyGreaterThan(power2, power1);
        end

        function testDistanceEffect(testCase)
            power1AU = PowerGenerated(10, 0.3, true, 1.0);
            power2AU = PowerGenerated(10, 0.3, true, 2.0);
            % Power decreases with square of distance
            testCase.verifyEqual(power1AU/power2AU, 4, 'RelTol', 0.01);
        end

        function testRealisticValues(testCase)
            % ISS-like solar panels: ~2500 m^2, ~14% efficiency
            power = PowerGenerated(2500, 0.14, true);
            % Should be in range of ~100-300 kW
            testCase.verifyGreaterThan(power, 50000);
            testCase.verifyLessThan(power, 500000);
        end
    end
end
