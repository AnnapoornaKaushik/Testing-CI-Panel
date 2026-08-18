classdef AnomalyFindTest < matlab.unittest.TestCase
    % System tests for anomaly detection in orbital data

    methods (Test)
        function testNoAnomaliesInCircularOrbit(testCase)
            % A perfectly circular orbit should have no radius anomalies
            mu = 398600.4418;
            r_mag = 7000;
            r0 = [r_mag; 0; 0];
            v0 = [0; sqrt(mu/r_mag); 0];

            nSteps = 100;
            dt = 60;
            radii = zeros(nSteps, 1);
            pos = r0; vel = v0;
            for i = 1:nSteps
                [pos, vel] = PropSat(pos, vel, dt, mu);
                radii(i) = norm(pos);
            end

            gradient_r = diff(radii);
            threshold = 3*std(gradient_r);
            anomalies = find(abs(gradient_r) > threshold);

            testCase.verifyEmpty(anomalies);
        end

        function testDetectsSpike(testCase)
            % Inject a spike and verify detection
            data = ones(100, 1) * 7000;
            data(50) = 7500; % Inject anomaly

            gradient_r = diff(data);
            threshold = 3*std(gradient_r);
            anomalies = find(abs(gradient_r) > threshold);

            testCase.verifyNotEmpty(anomalies);
        end

        function testDetectsDrift(testCase)
            % Gradual drift should not trigger anomaly
            data = linspace(7000, 7010, 100)';

            gradient_r = diff(data);
            threshold = 3*std(gradient_r);
            anomalies = find(abs(gradient_r) > threshold);

            testCase.verifyEmpty(anomalies);
        end
    end
end
