classdef StarterTest < matlab.unittest.TestCase
    %The starter files open, carry the agreed interface and do not already pass.

    properties (TestParameter)
        starter = struct( ...
            'rc', struct('example', '00-warmup-rc-circuit', 'model', 'rc_plant', ...
                'outports', {{'V_c'}}, 'variables', {{'R', 'C', 'V_in'}}, ...
                'suite', 'RcCircuitMilTest.m'), ...
            'cruise', struct('example', '02-adaptive-cruise-control', 'model', 'cruise_control', ...
                'outports', {{'v', 'F_cmd'}}, ...
                'variables', {{'m', 'b', 'Kp', 'Ki', 'Fmax', 'v_ref'}}, ...
                'suite', 'CruiseMilTest.m'), ...
            'motor', struct('example', '01-motor-control', 'model', 'motor_speed', ...
                'outports', {{'omega', 'V_cmd'}}, ...
                'variables', {{'J', 'b', 'Ke', 'Kt', 'R', 'L', 'Kp', 'Ki', 'Kd', 'N', 'Vmax', 'omega_ref'}}, ...
                'suite', 'MotorControlMilTest.m'), ...
            'acc', struct('example', '02-adaptive-cruise-control', 'model', 'acc_follow', ...
                'outports', {{'v', 'gap', 'a_cmd'}}, ...
                'variables', {{'v0', 'v_set', 'gap0', 't_lead', 'v_lead'}}, ...
                'suite', 'AccMilTest.m'), ...
            'btms', struct('example', '03-battery-thermal-mgmt', 'model', 'btms_control', ...
                'outports', {{'T', 'mode'}}, ...
                'variables', {{'T0', 'T_amb', 'q_load', 't_fault'}}, ...
                'suite', 'BtmsMilTest.m'));
    end

    methods (Test)
        function savedModelHasTheInterface(tc, starter)
            load_system(fullfile(tc.folder(starter), [starter.model '.slx']));
            tc.addTeardown(@close_system, starter.model, 0);

            tc.verifyInterface(starter);
        end

        function scriptBuildsAModelWithTheInterface(tc, starter)
            tc.applyFixture(matlab.unittest.fixtures.PathFixture(tc.folder(starter)));
            out = tc.applyFixture(matlab.unittest.fixtures.TemporaryFolderFixture);
            feval(['build_' starter.model], out.Folder);

            tc.verifyFalse(bdIsLoaded(starter.model), 'The script must close its model.');
            load_system(fullfile(out.Folder, [starter.model '.slx']));
            tc.addTeardown(@close_system, starter.model, 0);
            tc.verifyInterface(starter);
        end

        function failedScriptLeavesNothingOpen(tc, starter)
            out = tc.applyFixture(matlab.unittest.fixtures.TemporaryFolderFixture);
            script = ['build_' starter.model '.m'];
            code = fileread(fullfile(tc.folder(starter), script));
            writelines(replace(code, '% TODO 1', 'error(''todo:typo'', ''typo''); %'), ...
                fullfile(out.Folder, script));
            tc.applyFixture(matlab.unittest.fixtures.PathFixture(out.Folder));

            tc.verifyError(@() feval(['build_' starter.model], out.Folder), 'todo:typo');
            tc.verifyFalse(bdIsLoaded(starter.model));
        end

        function scriptKeepsUnsavedWork(tc, starter)
            tc.applyFixture(matlab.unittest.fixtures.PathFixture(tc.folder(starter)));
            out = tc.applyFixture(matlab.unittest.fixtures.TemporaryFolderFixture);
            new_system(starter.model);
            tc.addTeardown(@close_system, starter.model, 0);
            add_block('simulink/Sinks/Terminator', [starter.model '/MyWork']);

            tc.verifyError(@() feval(['build_' starter.model], out.Folder), 'starter:unsavedModel');
            tc.verifyTrue(bdIsLoaded(starter.model));
        end

        function untouchedStarterDoesNotPass(tc, starter)
            tc.applyFixture(matlab.unittest.fixtures.EnvironmentVariableFixture( ...
                'MODEL_DIR', tc.folder(starter)));

            results = runtests(fullfile(fileparts(mfilename('fullpath')), starter.suite));

            tc.verifyTrue(any([results.Failed]));
        end
        function untouchedScriptStarterDoesNotPass(tc, starter)
            tc.applyFixture(matlab.unittest.fixtures.EnvironmentVariableFixture( ...
                'MODEL_DIR', tc.folder(starter)));

            results = runtests(fullfile(fileparts(mfilename('fullpath')), ...
                strrep(starter.suite, 'MilTest', 'ScriptTest')));

            tc.verifyTrue(any([results.Failed]));
        end
    end

    methods
        function path = folder(~, starter)
            path = fullfile(fileparts(mfilename('fullpath')), '..', 'examples', ...
                starter.example, '03-modelling', 'starter');
        end

        function verifyInterface(tc, starter)
            ports = find_system(starter.model, 'SearchDepth', 1, 'BlockType', 'Outport');
            tc.verifyEqual(reshape(cellstr(get_param(ports, 'Name')), 1, []), starter.outports);
            workspace = get_param(starter.model, 'ModelWorkspace');
            for k = 1:numel(starter.variables)
                tc.verifyTrue(workspace.hasVariable(starter.variables{k}), starter.variables{k});
            end
        end
    end
end
