classdef MotorControlMilTest < matlab.unittest.TestCase
    %MIL tests for Example 01: DC motor speed control (REQ-001 to REQ-004).

    properties
        TempDir
        ModelName = 'motor_speed'
        OmegaRef = 1.0
    end

    methods (TestClassSetup)
        function addModellingFolderToPath(tc)
            modellingDir = fullfile(fileparts(mfilename('fullpath')), ...
                '..', 'examples', '01-motor-control', '03-modelling');
            tc.applyFixture(matlab.unittest.fixtures.PathFixture(modellingDir));
        end
    end

    methods (TestMethodSetup)
        function buildModel(tc)
            tc.TempDir = tempname;
            mkdir(tc.TempDir);
            build_motor_speed(tc.TempDir);
        end
    end

    methods (TestMethodTeardown)
        function cleanupModel(tc)
            if bdIsLoaded(tc.ModelName)
                close_system(tc.ModelName, 0);
            end
            if isfolder(tc.TempDir)
                rmdir(tc.TempDir, 's');
            end
        end
    end

    methods (Test)
        function testSettlingTime(tc)
            % REQ-001: 2% settling time < 2.0 s for 1.0 rad/s step
            out = sim(tc.ModelName, 'StopTime', '3');
            info = stepinfo(out.yout(:, 1), out.tout, tc.OmegaRef);
            tc.verifyLessThan(info.SettlingTime, 2.0, ...
                'REQ-001 failed: settling time exceeded 2.0 s.');
        end

        function testOvershoot(tc)
            % REQ-002: Overshoot < 5%
            out = sim(tc.ModelName, 'StopTime', '3');
            info = stepinfo(out.yout(:, 1), out.tout, tc.OmegaRef);
            tc.verifyLessThan(info.Overshoot, 5.0, ...
                'REQ-002 failed: overshoot exceeded 5%.');
        end

        function testSteadyStateError(tc)
            % REQ-003: Steady-state error < 1% at t = 3.0 s
            out = sim(tc.ModelName, 'StopTime', '3');
            err = abs(out.yout(end, 1) - tc.OmegaRef);
            tc.verifyLessThan(err, 0.01 * tc.OmegaRef, ...
                'REQ-003 failed: steady-state error exceeded 1%.');
        end

        function testZeroInput(tc)
            % REQ-004: Zero reference produces zero speed
            mdlWks = get_param(tc.ModelName, 'ModelWorkspace');
            mdlWks.assignin('omega_ref', 0);
            out = sim(tc.ModelName, 'StopTime', '3');
            tc.verifyLessThanOrEqual(max(abs(out.yout(:, 1))), 1e-6, ...
                'REQ-004 failed: motor speed drifted under zero reference.');
        end
    end
end
