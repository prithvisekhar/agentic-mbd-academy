classdef RcCircuitMilTest < matlab.unittest.TestCase
    %MIL tests for Example 00: first-order RC circuit (REQ-001 to REQ-003).

    properties
        ModelName = 'rc_plant'
        R = 10e3
        C = 100e-6
        V_in = 5
    end

    methods (TestClassSetup)
        function addModellingFolderToPath(tc)
            solutionDir = fullfile(fileparts(mfilename('fullpath')), ...
                '..', 'examples', '00-warmup-rc-circuit', '03-modelling', 'solution');
            if isfolder(solutionDir)
                tc.applyFixture(matlab.unittest.fixtures.PathFixture(solutionDir));
            end
        end
    end

    methods (TestMethodSetup)
        function loadModel(tc)
            % MODEL_DIR set: judge the learner's model there. Unset: build the solution,
            % which only exists on the solution branch.
            modelDir = getenv('MODEL_DIR');
            if isempty(modelDir)
                tc.assumeTrue(exist('build_rc_plant', 'file') == 2 && isempty(getenv('MBD_NO_SOLUTION')), ...
                    'Not attempted: set MODEL_DIR to your model folder.');
                folder = tc.applyFixture(matlab.unittest.fixtures.TemporaryFolderFixture);
                build_rc_plant(folder.Folder, tc.R, tc.C, tc.V_in);
            else
                file = fullfile(modelDir, [tc.ModelName '.slx']);
                tc.assertTrue(isfile(file), ['MODEL_DIR has no model: ' file]);
                tc.assertFalse(bdIsLoaded(tc.ModelName), ...
                    ['Close ' tc.ModelName ' first so unsaved work is not lost.']);
                load_system(file);
            end
            % Registered only after loading, so a model you had open is never closed.
            tc.addTeardown(@close_system, tc.ModelName, 0);
        end
    end

    methods
        function out = simulate(tc, stopTime)
            % Set logging here so a learner's model needs no data-export settings.
            out = sim(tc.ModelName, 'StopTime', stopTime, 'ReturnWorkspaceOutputs', 'on', ...
                'SaveTime', 'on', 'TimeSaveName', 'tout', ...
                'SaveOutput', 'on', 'OutputSaveName', 'yout', 'SaveFormat', 'Array');
        end
    end

    methods (Test)
        function testTimeConstant(tc)
            % REQ-001: V_c(tau) = V_in * (1 - exp(-1)) within +/- 2% of V_in
            tau = tc.R * tc.C;
            out = tc.simulate(num2str(5 * tau));
            vcAtTau = interp1(out.tout, out.yout(:, 1), tau);
            expected = tc.V_in * (1 - exp(-1));
            tc.verifyEqual(vcAtTau, expected, 'AbsTol', 0.02 * tc.V_in, ...
                'REQ-001 failed: V_c(tau) did not match 63.2% of V_in.');
        end

        function testSteadyState(tc)
            % REQ-002: V_c(5*tau) within +/- 2% of V_in
            tau = tc.R * tc.C;
            out = tc.simulate(num2str(5 * tau));
            vcEnd = out.yout(end, 1);
            tc.verifyEqual(vcEnd, tc.V_in, 'AbsTol', 0.02 * tc.V_in, ...
                'REQ-002 failed: V_c(5*tau) did not settle within tolerance.');
        end

        function testZeroInput(tc)
            % REQ-003: With V_in = 0 V and V_c(0) = 0 V, V_c stays 0 V +/- 1 mV
            mdlWks = get_param(tc.ModelName, 'ModelWorkspace');
            tc.assertTrue(mdlWks.hasVariable('V_in'), ...
                'The model workspace must define V_in.');
            mdlWks.assignin('V_in', 0);
            out = tc.simulate('5');
            tc.verifyLessThanOrEqual(max(abs(out.yout(:, 1))), 1e-3, ...
                'REQ-003 failed: V_c drifted under zero input.');
        end
    end
end
