function plan = buildfile
% MATLAB build file. Run locally with:  buildtool test
import matlab.buildtool.tasks.TestTask
plan = buildplan(localfunctions);
plan("test") = TestTask("tests", SourceFiles = "examples");
plan.DefaultTasks = "test";
end
