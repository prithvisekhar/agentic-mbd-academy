classdef StateflowTest < matlab.unittest.TestCase
    %Stateflow exercises: the mode logic is a chart and the model still meets its requirements.
    %   Set MODEL_DIR to the folder with your model. Needs Stateflow.

    properties (TestParameter)
        chartExample = struct( ...
            'acc', {{'02-adaptive-cruise-control', 'acc_follow', 'AccMilTest.m', 2}}, ...
            'btms', {{'03-battery-thermal-mgmt', 'btms_control', 'BtmsMilTest.m', 4}});
    end

    methods (Test)
        function chartMeetsRequirements(tc, chartExample)
            [example, model, suite, minStates] = chartExample{:};
            tests = fileparts(mfilename('fullpath'));
            folder = getenv('MODEL_DIR');
            if isempty(folder)
                folder = fullfile(tests, '..', 'examples', example, '03-modelling', 'solution', 'stateflow');
                tc.assumeTrue(isempty(getenv('MBD_NO_SOLUTION')), 'Not attempted: set MODEL_DIR to your model folder.');
            end
            file = fullfile(folder, [model '.slx']);
            tc.assumeTrue(isfile(file), ['Not attempted: no ' file]);
            tc.applyFixture(matlab.unittest.fixtures.EnvironmentVariableFixture('MODEL_DIR', folder));

            tc.assertFalse(bdIsLoaded(model), 'Close the model first so unsaved work is not lost.');
            load_system(file);
            closeModel = onCleanup(@() close_system(model, 0));
            diagram = find(sfroot, '-isa', 'Simulink.BlockDiagram', 'Name', model);
            charts = find(diagram, '-isa', 'Stateflow.Chart');
            tc.assertNotEmpty(charts, 'There is no Stateflow chart in the model.');
            tc.verifyGreaterThanOrEqual(numel(find(charts, '-isa', 'Stateflow.State')), minStates, ...
                'Each mode should be a state.');
            clear closeModel

            results = runtests(fullfile(tests, suite));

            tc.verifyTrue(all([results.Passed]), 'The model does not meet its requirements.');
        end
    end
end
