classdef SolutionTest < matlab.unittest.TestCase
    %Solution branch only: the saved .slx solutions must meet the requirements.

    properties (TestParameter)
        solution = struct( ...
            'rc', {{'00-warmup-rc-circuit', 'RcCircuitMilTest.m', 'rc_plant'}}, ...
            'motor', {{'01-motor-control', 'MotorControlMilTest.m', 'motor_speed'}}, ...
            'cruise', {{'02-adaptive-cruise-control', 'CruiseMilTest.m', 'cruise_control'}}, ...
            'acc', {{'02-adaptive-cruise-control', 'AccMilTest.m', 'acc_follow'}}, ...
            'btms', {{'03-battery-thermal-mgmt', 'BtmsMilTest.m', 'btms_control'}});
        agent = struct( ...
            'rc', {{'00-warmup-rc-circuit', 'RcCircuit'}}, ...
            'motor', {{'01-motor-control', 'MotorControl'}}, ...
            'acc', {{'02-adaptive-cruise-control', 'Acc'}}, ...
            'btms', {{'03-battery-thermal-mgmt', 'Btms'}});
    end

    methods (Test)
        function savedModelPassesRequirements(tc, solution)
            tests = fileparts(mfilename('fullpath'));
            tc.applyFixture(matlab.unittest.fixtures.EnvironmentVariableFixture('MODEL_DIR', ...
                fullfile(tests, '..', 'examples', solution{1}, '03-modelling', 'solution')));

            results = runtests(fullfile(tests, solution{2}));

            tc.verifyTrue(all([results.Passed]));
        end

        function savedScriptPassesRequirements(tc, solution)
            tests = fileparts(mfilename('fullpath'));
            tc.applyFixture(matlab.unittest.fixtures.EnvironmentVariableFixture('MODEL_DIR', ...
                fullfile(tests, '..', 'examples', solution{1}, '03-modelling', 'solution')));

            results = runtests(fullfile(tests, strrep(solution{2}, 'MilTest', 'ScriptTest')));

            tc.verifyTrue(all([results.Passed]));
        end

        function agentAnswerPassesRequirements(tc, agent)
            tests = fileparts(mfilename('fullpath'));
            tc.applyFixture(matlab.unittest.fixtures.EnvironmentVariableFixture('MODEL_DIR', ...
                fullfile(tests, '..', 'examples', agent{1}, '03-modelling', 'solution', 'agentic')));

            results = runtests({fullfile(tests, [agent{2} 'MilTest.m']), ...
                fullfile(tests, [agent{2} 'ScriptTest.m'])});

            tc.verifyTrue(all([results.Passed]));
        end

        function agentBuilderKeepsUnsavedWork(tc, agent)
            model = tc.modelOf(agent{2});
            tc.applyFixture(matlab.unittest.fixtures.PathFixture(fullfile(fileparts(mfilename('fullpath')), ...
                '..', 'examples', agent{1}, '03-modelling', 'solution', 'agentic')));
            out = tc.applyFixture(matlab.unittest.fixtures.TemporaryFolderFixture);
            new_system(model);
            tc.addTeardown(@close_system, model, 0);
            add_block('simulink/Sinks/Terminator', [model '/MyWork']);

            tc.verifyError(@() feval(['build_' model], out.Folder), 'solution:unsavedModel');
            tc.verifyTrue(bdIsLoaded(model));
        end

        function builderKeepsUnsavedWork(tc, solution)
            folder = fullfile(fileparts(mfilename('fullpath')), '..', 'examples', solution{1}, '03-modelling', 'solution');
            model = solution{3};
            tc.applyFixture(matlab.unittest.fixtures.PathFixture(folder));
            out = tc.applyFixture(matlab.unittest.fixtures.TemporaryFolderFixture);
            new_system(model);
            tc.addTeardown(@close_system, model, 0);
            add_block('simulink/Sinks/Terminator', [model '/MyWork']);

            tc.verifyError(@() feval(['build_' model], out.Folder), 'solution:unsavedModel');
            tc.verifyTrue(bdIsLoaded(model));
        end
    end

    methods
        function name = modelOf(~, suite)
            models = struct('RcCircuit', 'rc_plant', 'MotorControl', 'motor_speed', ...
                'Acc', 'acc_follow', 'Btms', 'btms_control');
            name = models.(suite);
        end
    end
end
