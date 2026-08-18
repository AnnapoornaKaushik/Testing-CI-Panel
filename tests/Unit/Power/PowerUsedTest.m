classdef PowerUsedTest < matlab.unittest.TestCase
    % Unit tests for PowerUsed function

    methods (Test)
        function testDefaultSubsystems(testCase)
            power = PowerUsed();
            testCase.verifyGreaterThan(power, 0);
        end

        function testAllActive(testCase)
            subsystems(1).name = 'A';
            subsystems(1).power = 100;
            subsystems(1).active = true;

            subsystems(2).name = 'B';
            subsystems(2).power = 50;
            subsystems(2).active = true;

            power = PowerUsed(subsystems);
            testCase.verifyEqual(power, 150);
        end

        function testNoneActive(testCase)
            subsystems(1).name = 'A';
            subsystems(1).power = 100;
            subsystems(1).active = false;

            subsystems(2).name = 'B';
            subsystems(2).power = 50;
            subsystems(2).active = false;

            power = PowerUsed(subsystems);
            testCase.verifyEqual(power, 0);
        end

        function testPartiallyActive(testCase)
            subsystems(1).name = 'A';
            subsystems(1).power = 100;
            subsystems(1).active = true;

            subsystems(2).name = 'B';
            subsystems(2).power = 50;
            subsystems(2).active = false;

            subsystems(3).name = 'C';
            subsystems(3).power = 75;
            subsystems(3).active = true;

            power = PowerUsed(subsystems);
            testCase.verifyEqual(power, 175);
        end
    end
end
