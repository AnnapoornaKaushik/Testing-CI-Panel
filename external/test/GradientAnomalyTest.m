classdef GradientAnomalyTest < matlab.unittest.TestCase

    properties (TestParameter)
        Tag = {'GradientMethod'}
    end

    methods (Test)
        function testDetectsSpike(testCase)
            data = ones(100,1);
            data(50) = 10; % Inject spike
            [anomalies, ~] = gradientAnomaly(data, 3);
            testCase.verifyNotEmpty(anomalies);
        end

        function testNoFalsePositives(testCase)
            data = ones(100,1);
            [anomalies, ~] = gradientAnomaly(data, 3);
            testCase.verifyEmpty(anomalies);
        end

        function testScoresComputed(testCase)
            data = randn(100,1);
            [~, scores] = gradientAnomaly(data, 3);
            testCase.verifyEqual(length(scores), 99);
            testCase.verifyTrue(all(scores >= 0));
        end
    end
end
