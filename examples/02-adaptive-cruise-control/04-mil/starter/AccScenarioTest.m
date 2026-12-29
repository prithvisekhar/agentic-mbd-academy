classdef AccScenarioTest < matlab.unittest.TestCase
    %Scenario tests for adaptive cruise control, on your script and your model.
    %   Set MODEL_DIR to the folder with simulate_acc.m and/or acc_follow.slx.

    properties (ClassSetupParameter)
        option = {'script', 'model'};
    end

    properties
        isModel
    end

    methods (TestClassSetup)
        function load(tc, option)
            folder = getenv('MODEL_DIR');
            files = struct('script', 'simulate_acc.m', 'model', 'acc_follow.slx');
            if isempty(folder)
                folder = fullfile(fileparts(mfilename('fullpath')), '..', '..', ...
                    '03-modelling', 'solution');
                tc.assumeTrue(isfile(fullfile(folder, files.(option))) && isempty(getenv('MBD_NO_SOLUTION')), ...
                    'Not attempted: set MODEL_DIR to your folder.');
            else
                tc.assertTrue(isfile(fullfile(folder, files.script)) || isfile(fullfile(folder, files.model)), ...
                    ['No simulate_acc.m or acc_follow.slx in ' folder]);
                tc.assumeTrue(isfile(fullfile(folder, files.(option))), ['No ' files.(option)]);
            end
            tc.isModel = strcmp(option, 'model');
            if tc.isModel
                tc.assertFalse(bdIsLoaded('acc_follow'), 'Close acc_follow first so unsaved work is not lost.');
                load_system(fullfile(folder, files.model));
                tc.addTeardown(@close_system, 'acc_follow', 0);
            else
                tc.applyFixture(matlab.unittest.fixtures.PathFixture(folder));
            end
        end
    end

    methods (Test)
        function testCutIn(tc)
            % A vehicle cuts in 20 m ahead. You do 25 m/s, it does 25 m/s, for 60 s.
            tc.verifyFail('TODO: simulate it, then verify what a safe ACC must do.');
        end

        function testLeadPullsAway(tc)
            % You follow at 25 m/s, 42.5 m behind. From 10 s to 17 s the lead speeds up
            % to 32 m/s, above your set speed of 30 m/s. Run for 90 s.
            tc.verifyFail('TODO: simulate it, then verify what a safe ACC must do.');
        end

        function testLeadStops(tc)
            % You follow at 25 m/s, 42.5 m behind. From 10 s to 35 s the lead slows
            % to a stop. Run for 90 s.
            tc.verifyFail('TODO: simulate it, then verify what a safe ACC must do.');
        end
    end

    methods
        function [t, v, gap, a_cmd] = simulate(tc, v0, v_set, gap0, t_lead, v_lead)
            if tc.isModel
                in = Simulink.SimulationInput('acc_follow');
                values = struct('v0', v0, 'v_set', v_set, 'gap0', gap0, 't_lead', t_lead, 'v_lead', v_lead);
                for name = fieldnames(values).'
                    in = in.setVariable(name{1}, values.(name{1}), 'Workspace', 'acc_follow');
                end
                in = in.setModelParameter('StopTime', num2str(t_lead(end)), 'ReturnWorkspaceOutputs', 'on', ...
                    'SaveTime', 'on', 'TimeSaveName', 'tout', 'SaveOutput', 'on', ...
                    'OutputSaveName', 'yout', 'SaveFormat', 'Array');
                out = sim(in);
                t = out.tout;
                v = out.yout(:, 1);
                gap = out.yout(:, 2);
                a_cmd = out.yout(:, 3);
            else
                [t, v, gap, a_cmd] = simulate_acc(v0, v_set, gap0, t_lead, v_lead);
            end
            tc.assertEqual(t(end), t_lead(end), 'AbsTol', 1e-6, 'The simulation must cover the whole lead profile.');
        end
    end
end
