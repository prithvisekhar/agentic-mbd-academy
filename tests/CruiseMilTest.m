classdef CruiseMilTest < CruiseScriptTest
    %The CruiseScriptTest requirements, judged on the Simulink model cruise_control.

    methods (TestMethodSetup)
        function useScript(tc)
            % Overrides the script setup: load a model instead.
            folder = getenv('MODEL_DIR');
            if isempty(folder)
                folder = fullfile(fileparts(mfilename('fullpath')), '..', 'examples', ...
                    '02-adaptive-cruise-control', '03-modelling', 'solution');
                tc.assumeTrue(isfile(fullfile(folder, 'cruise_control.slx')) && isempty(getenv('MBD_NO_SOLUTION')), ...
                    'Not attempted: set MODEL_DIR to your model folder.');
            end
            file = fullfile(folder, 'cruise_control.slx');
            tc.assertTrue(isfile(file), ['No model: ' file]);
            tc.assertFalse(bdIsLoaded('cruise_control'), 'Close cruise_control first so unsaved work is not lost.');
            load_system(file);
            tc.addTeardown(@close_system, 'cruise_control', 0);
        end
    end

    methods
        function [t, v, F_cmd] = simulate(tc, v_ref, t_end)
            in = Simulink.SimulationInput('cruise_control');
            in = in.setVariable('v_ref', v_ref, 'Workspace', 'cruise_control');
            in = in.setModelParameter('StopTime', num2str(t_end), 'ReturnWorkspaceOutputs', 'on', ...
                'SaveTime', 'on', 'TimeSaveName', 'tout', 'SaveOutput', 'on', ...
                'OutputSaveName', 'yout', 'SaveFormat', 'Array');
            out = sim(in);
            t = out.tout;
            v = out.yout(:, 1);
            F_cmd = out.yout(:, 2);
            tc.assertEqual(t(end), t_end, 'AbsTol', 1e-6, 'The simulation must run to t_end.');
        end
    end
end
