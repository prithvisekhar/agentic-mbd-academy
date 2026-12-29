classdef AccExerciseSolutionTest < matlab.unittest.TestCase
    %Solution branch only: answers to the 02 traceability and scenario exercises.
    %   Set SCENARIO_DIR to the folder with your AccScenarioTest.m to grade your own.

    properties (TestParameter)
        option = {'simulink', 'matlab'};
        fault = struct( ...
            'noSpacingMode', {{'if spacing' + string(newline), 'if false' + string(newline)}}, ...
            'alwaysSpacingMode', {{'if spacing' + string(newline), 'if true' + string(newline)}}, ...
            'shortHeadway', {{'(5 + 1.5 * v(k))', '(5 + 1.0 * v(k))'}});
    end

    methods (Test)
        function solutionTraceIsComplete(tc, option)
            tc.applyFixture(matlab.unittest.fixtures.PathFixture(tc.example('01-requirements')));
            findings = check_trace(tc.example('01-requirements', 'solution', ['trace_acc_' option '.csv']), ...
                tc.example('03-modelling', 'solution'));
            tc.verifyEmpty(findings.Problem);
        end

        function scenariosPassOnTheReference(tc)
            tc.useModelDir(tc.example('03-modelling', 'solution'));
            results = runtests(tc.scenarios());
            tc.verifyTrue(all([results.Passed]));
        end

        function scenariosCatchTheFault(tc, fault)
            code = string(fileread(tc.example('03-modelling', 'solution', 'simulate_acc.m')));
            code = replace(code, sprintf('\r\n'), newline);
            tc.assertSubstring(code, fault{1}, 'The fault no longer applies to the reference script.');
            out = tc.applyFixture(matlab.unittest.fixtures.TemporaryFolderFixture);
            writelines(replace(code, fault{1}, fault{2}), fullfile(out.Folder, 'simulate_acc.m'));
            tc.useModelDir(out.Folder);

            results = runtests(tc.scenarios());

            tc.verifyTrue(any([results.Failed]), 'The faulty script passed every scenario.');
        end
    end

    methods
        function path = example(~, varargin)
            path = fullfile(fileparts(mfilename('fullpath')), '..', 'examples', ...
                '02-adaptive-cruise-control', varargin{:});
        end

        function file = scenarios(tc)
            folder = getenv('SCENARIO_DIR');
            if isempty(folder)
                folder = tc.example('04-mil', 'solution');
            end
            file = fullfile(folder, 'AccScenarioTest.m');
        end

        function useModelDir(tc, folder)
            tc.applyFixture(matlab.unittest.fixtures.EnvironmentVariableFixture('MODEL_DIR', folder));
        end
    end
end
