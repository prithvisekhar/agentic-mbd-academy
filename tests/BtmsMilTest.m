classdef BtmsMilTest < BtmsScriptTest
    %The BtmsScriptTest requirements, judged on the Simulink model btms_control.

    methods (TestMethodSetup)
        function useScript(tc)
            % Overrides the script setup: load a model instead.
            folder = getenv('MODEL_DIR');
            if isempty(folder)
                folder = fullfile(fileparts(mfilename('fullpath')), '..', 'examples', ...
                    '03-battery-thermal-mgmt', '03-modelling', 'solution');
                tc.assumeTrue(isfile(fullfile(folder, 'btms_control.slx')) && isempty(getenv('MBD_NO_SOLUTION')), ...
                    'Not attempted: set MODEL_DIR to your model folder.');
            end
            file = fullfile(folder, 'btms_control.slx');
            tc.assertTrue(isfile(file), ['No model: ' file]);
            tc.assertFalse(bdIsLoaded('btms_control'), 'Close btms_control first so unsaved work is not lost.');
            load_system(file);
            tc.addTeardown(@close_system, 'btms_control', 0);
        end
    end

    methods
        function [t, T, mode] = simulate(tc, T0, T_amb, q_load, t_end, t_fault)
            in = Simulink.SimulationInput('btms_control');
            values = struct('T0', T0, 'T_amb', T_amb, 'q_load', q_load, 't_fault', t_fault);
            for name = fieldnames(values).'
                in = in.setVariable(name{1}, values.(name{1}), 'Workspace', 'btms_control');
            end
            in = in.setModelParameter('StopTime', num2str(t_end), 'ReturnWorkspaceOutputs', 'on', ...
                'SaveTime', 'on', 'TimeSaveName', 'tout', 'SaveOutput', 'on', ...
                'OutputSaveName', 'yout', 'SaveFormat', 'Array');
            out = sim(in);
            t = out.tout;
            T = out.yout(:, 1);
            mode = out.yout(:, 2);
            tc.assertEqual(t(end), t_end, 'AbsTol', 1e-6, 'The simulation must run to t_end.');
        end
    end
end
