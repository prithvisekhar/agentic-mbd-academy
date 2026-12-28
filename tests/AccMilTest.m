classdef AccMilTest < AccScriptTest
    %The AccScriptTest requirements, judged on the Simulink model acc_follow.

    methods (TestMethodSetup)
        function useScript(tc)
            % Overrides the script setup: load a model instead.
            folder = getenv('MODEL_DIR');
            if isempty(folder)
                folder = fullfile(fileparts(mfilename('fullpath')), '..', 'examples', ...
                    '02-adaptive-cruise-control', '03-modelling', 'solution');
                tc.assumeTrue(isfile(fullfile(folder, 'acc_follow.slx')) && isempty(getenv('MBD_NO_SOLUTION')), ...
                    'Not attempted: set MODEL_DIR to your model folder.');
            end
            file = fullfile(folder, 'acc_follow.slx');
            tc.assertTrue(isfile(file), ['No model: ' file]);
            tc.assertFalse(bdIsLoaded('acc_follow'), 'Close acc_follow first so unsaved work is not lost.');
            load_system(file);
            tc.addTeardown(@close_system, 'acc_follow', 0);
        end
    end

    methods
        function [t, v, gap, a_cmd] = simulate(tc, v0, v_set, gap0, t_lead, v_lead)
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
            tc.assertEqual(t(end), t_lead(end), 'AbsTol', 1e-6, 'The simulation must cover the whole lead profile.');
        end
    end
end
