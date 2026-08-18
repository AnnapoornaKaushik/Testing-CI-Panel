classdef TestingConvention < matlab.buildtool.conventions.Convention

    properties
        ReportCoverage (1,1) logical = false;
        MexOutputFolder (1,1) string = "out";
        TestFolder (1,1) string = strcat("test",filesep);
        TestTagFiltering = {'Long Duration'};
    end

    methods
        function plan = apply(~, plan)
            % import matlab.buildtool.tasks.*
            % import matlab.buildtool.Task
            %
            % tbxName = "Common Aerospace Functions";
            % plan("package") = Task(Description="Package the folder into an mltbx", ...
            %     Dependencies=["mex" "pcode" "qualifyExt" "CodeIssues"], ...
            %     Inputs=["out/**/*.*","external/**/*.*","examples/**/*.*"], Outputs="Common Aerospace Functions.mltbx", ...
            %     Actions = @(ctx) packageTask(ctx, tbxName));
        end
    end
end
