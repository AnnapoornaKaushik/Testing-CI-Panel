function plan = buildfile

import matlab.buildtool.tasks.*

plan = buildplan(localfunctions);

plan("mex") = MexTask.forEachFile(fullfile("src","*.c"), fullfile("out"));
plan("test") = TestTask("test/");
plan("test").Dependencies = "mex";

plan.DefaultTasks = "test";
end
