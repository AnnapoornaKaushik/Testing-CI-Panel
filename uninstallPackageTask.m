classdef uninstallPackageTask < matlab.buildtool.Task

    properties
        OutputFolder matlab.buildtool.io.File {mustBeScalarOrEmpty}
    end

    methods
        function task = uninstallPackageTask()
        end

        function tf = runOnClient(~)
            tf = true;
        end
    end

    methods (TaskAction)
        function installMLTBX(~,~)
            clear mex
            addons = matlab.addons.toolbox.installedToolboxes;
            if ~isempty(addons)
                idx = find(strcmp({addons.Name}, "Common Aerospace Functions"));
                if ~isempty(idx)
                    matlab.addons.toolbox.uninstallToolbox(addons(idx));
                end
            end
        end
    end

end
