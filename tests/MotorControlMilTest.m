classdef MotorControlMilTest < matlab.unittest.TestCase
    %MIL tests for Example 01: DC motor speed control (REQ-001 to REQ-005).

    properties
        ModelName = 'motor_speed'
        OmegaRef = 1.0
        VoltageLimit = 12
    end

    methods (TestClassSetup)
        function addModellingFolderToPath(tc)
            solutionDir = fullfile(fileparts(mfilename('fullpath')), ...
                '..', 'examples', '01-motor-control', '03-modelling', 'solution');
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
                tc.assumeTrue(exist('build_motor_speed', 'file') == 2 && isempty(getenv('MBD_NO_SOLUTION')), ...
                    'Not attempted: set MODEL_DIR to your model folder.');
                folder = tc.applyFixture(matlab.unittest.fixtures.TemporaryFolderFixture);
                build_motor_speed(folder.Folder);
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
        function testSettlingTime(tc)
            % REQ-001: 2% settling time < 2.0 s for 1.0 rad/s step
            out = tc.simulate('3');
            info = stepinfo(out.yout(:, 1), out.tout, tc.OmegaRef);
            tc.verifyLessThan(info.SettlingTime, 2.0, ...
                'REQ-001 failed: settling time exceeded 2.0 s.');
        end

        function testOvershoot(tc)
            % REQ-002: Overshoot < 5%
            out = tc.simulate('3');
            info = stepinfo(out.yout(:, 1), out.tout, tc.OmegaRef);
            tc.verifyLessThan(info.Overshoot, 5.0, ...
                'REQ-002 failed: overshoot exceeded 5%.');
        end

        function testSteadyStateError(tc)
            % REQ-003: Steady-state error < 1% at t = 3.0 s
            out = tc.simulate('3');
            err = abs(out.yout(end, 1) - tc.OmegaRef);
            tc.verifyLessThan(err, 0.01 * tc.OmegaRef, ...
                'REQ-003 failed: steady-state error exceeded 1%.');
        end

        function testActuatorLimit(tc)
            % REQ-005: |V_cmd| <= 12 V. V_cmd is the second root Outport.
            out = tc.simulate('3');
            tc.assertEqual(size(out.yout, 2), 2, ...
                'REQ-005: the model needs V_cmd as its second root Outport.');
            tc.verifyLessThanOrEqual(max(abs(out.yout(:, 2))), tc.VoltageLimit + 1e-9, ...
                'REQ-005 failed: controller commanded more than 12 V.');
            verifyMotorPlant(tc, out.tout, out.yout(:, 1), out.yout(:, 2));
        end

        function testZeroInput(tc)
            % REQ-004: Zero reference produces zero speed
            mdlWks = get_param(tc.ModelName, 'ModelWorkspace');
            tc.assertTrue(mdlWks.hasVariable('omega_ref'), ...
                'The model workspace must define omega_ref.');
            mdlWks.assignin('omega_ref', 0);
            out = tc.simulate('3');
            tc.verifyLessThanOrEqual(max(abs(out.yout(:, 1))), 1e-6, ...
                'REQ-004 failed: motor speed drifted under zero reference.');
        end
    end
end
