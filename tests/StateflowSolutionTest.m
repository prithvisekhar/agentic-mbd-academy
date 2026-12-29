classdef StateflowSolutionTest < matlab.unittest.TestCase
    %Solution branch only: the chart builders produce models that pass StateflowTest.

    properties (TestParameter)
        builder = struct( ...
            'acc', {{'02-adaptive-cruise-control', 'build_acc_follow'}}, ...
            'btms', {{'03-battery-thermal-mgmt', 'build_btms_control'}});
    end

    methods (Test)
        function builtChartMeetsRequirements(tc, builder)
            tests = fileparts(mfilename('fullpath'));
            tc.applyFixture(matlab.unittest.fixtures.PathFixture(fullfile(tests, '..', 'examples', ...
                builder{1}, '03-modelling', 'solution', 'stateflow')));
            out = tc.applyFixture(matlab.unittest.fixtures.TemporaryFolderFixture);
            feval(builder{2}, out.Folder);
            tc.applyFixture(matlab.unittest.fixtures.EnvironmentVariableFixture('MODEL_DIR', out.Folder));

            results = runtests(fullfile(tests, 'StateflowTest.m'));

            % The other example's case is skipped: it has no model in this folder.
            tc.verifyFalse(any([results.Failed]));
            tc.verifyEqual(nnz([results.Passed]), 1);
        end
    end
end
