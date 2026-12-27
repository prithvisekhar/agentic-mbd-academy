classdef SolutionTest < matlab.unittest.TestCase
    %Solution branch only: the saved .slx solutions must meet the requirements.

    properties (TestParameter)
        solution = struct( ...
            'rc', {{'00-warmup-rc-circuit', 'RcCircuitMilTest.m'}}, ...
            'motor', {{'01-motor-control', 'MotorControlMilTest.m'}});
    end

    methods (Test)
        function savedModelPassesRequirements(tc, solution)
            tests = fileparts(mfilename('fullpath'));
            tc.applyFixture(matlab.unittest.fixtures.EnvironmentVariableFixture('MODEL_DIR', ...
                fullfile(tests, '..', 'examples', solution{1}, '03-modelling', 'solution')));

            results = runtests(fullfile(tests, solution{2}));

            tc.verifyTrue(all([results.Passed]));
        end
    end
end
