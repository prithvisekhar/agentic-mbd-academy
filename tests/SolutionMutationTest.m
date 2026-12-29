classdef SolutionMutationTest < matlab.unittest.TestCase
    %Each deliberate fault put into a reference script must make its tests fail.

    properties (TestParameter)
        fault = struct( ...
            'btmsNoLatch', {{'btms', 'if m == 3 || reading < -40', 'm = m * (m ~= 3); if reading < -40'}}, ...
            'btmsFaultKeepsActuators', {{'btms', 'q = 200 * (m == 2) - 300 * (m == 1) + q_load', ...
                'if m ~= 3, u = 200 * (m == 2) - 300 * (m == 1); end; q = u + q_load'}}, ...
            'btmsHeaterAndCooler', {{'btms', 'q = 200 * (m == 2) - 300 * (m == 1)', ...
                'q = 200 * (m == 2 || m == 1) - 300 * (m == 1)'}}, ...
            'accNoUpperLimit', {{'acc', 'min(max(a_cmd(k), -3), 2)', 'max(a_cmd(k), -3)'}}, ...
            'accWrongInitialGap', {{'acc', 'gap(1) = gap0;', 'gap(1) = 60;'}});
    end

    methods (Test)
        function faultIsDetected(tc, fault)
            [name, from, to] = fault{:};
            examples = struct('btms', {{'03-battery-thermal-mgmt', 'BtmsScriptTest.m'}}, ...
                'acc', {{'02-adaptive-cruise-control', 'AccScriptTest.m'}});
            [example, suite] = examples.(name){:};
            here = fileparts(mfilename('fullpath'));
            script = ['simulate_' name '.m'];
            code = fileread(fullfile(here, '..', 'examples', example, '03-modelling', 'solution', script));
            tc.assertSubstring(code, from, 'The fault no longer applies to the reference script.');
            out = tc.applyFixture(matlab.unittest.fixtures.TemporaryFolderFixture);
            writelines(replace(code, from, to), fullfile(out.Folder, script));
            tc.applyFixture(matlab.unittest.fixtures.EnvironmentVariableFixture('MODEL_DIR', out.Folder));

            results = runtests(fullfile(here, suite));

            tc.verifyTrue(any([results.Failed]), 'The faulty script passed every test.');
        end
    end
end
