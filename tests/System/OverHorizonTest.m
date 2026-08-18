classdef OverHorizonTest < matlab.unittest.TestCase
    % System tests for satellite visibility over horizon

    methods (Test)
        function testDirectlyOverhead(testCase)
            % Satellite directly above ground station should be visible
            R_earth = 6378.137;
            gsLat = 30; gsLon = -90; gsAlt = 0;

            gsPos = [(R_earth+gsAlt)*cosd(gsLat)*cosd(gsLon); ...
                     (R_earth+gsAlt)*cosd(gsLat)*sind(gsLon); ...
                     (R_earth+gsAlt)*sind(gsLat)];

            satPos = gsPos / norm(gsPos) * (R_earth + 400); % 400 km above

            visible = SatVisibility(satPos, gsPos, 5);
            testCase.verifyTrue(visible);
        end

        function testBelowHorizon(testCase)
            % Satellite on opposite side of Earth should not be visible
            R_earth = 6378.137;
            gsPos = [R_earth; 0; 0];
            satPos = [-R_earth - 400; 0; 0]; % Opposite side

            visible = SatVisibility(satPos, gsPos, 5);
            testCase.verifyFalse(visible);
        end

        function testLowElevation(testCase)
            % Test visibility near the horizon
            R_earth = 6378.137;
            gsPos = [R_earth; 0; 0];
            % Satellite at very low elevation
            satPos = [R_earth + 400; R_earth*5; 0];

            visible = SatVisibility(satPos, gsPos, 45);
            testCase.verifyFalse(visible);
        end
    end
end
