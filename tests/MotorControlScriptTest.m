classdef MotorControlScriptTest < matlab.unittest.TestCase
    %REQ-001 to REQ-005 for the MATLAB-only simulation, simulate_motor.

    methods (TestMethodSetup)
        function useScript(tc)
            % MODEL_DIR set: judge the script there. Unset: judge the solution,
            % which only exists on the solution branch.
            folder = getenv('MODEL_DIR');
            if isempty(folder)
                folder = fullfile(fileparts(mfilename('fullpath')), '..', 'examples', ...
                    '01-motor-control', '03-modelling', 'solution');
                tc.assumeTrue(isfile(fullfile(folder, 'simulate_motor.m')) && isempty(getenv('MBD_NO_SOLUTION')), ...
                    'Not attempted: set MODEL_DIR to the folder with your simulate_motor.m.');
            else
                tc.assertTrue(isfile(fullfile(folder, 'simulate_motor.m')), ['No simulate_motor.m in ' folder]);
            end
            tc.applyFixture(matlab.unittest.fixtures.PathFixture(folder));
        end
    end

    methods
        function [t, omega, V_cmd] = simulate(tc, omega_ref)
            [t, omega, V_cmd] = simulate_motor(omega_ref);
            tc.assertEqual(t(end), 3, 'AbsTol', 1e-6, 'The simulation must cover 0 to 3 s.');
        end
    end

    methods (Test)
        function testSettlingTime(tc)
            [t, omega] = tc.simulate(1);
            info = stepinfo(omega, t, 1);
            tc.verifyLessThan(info.SettlingTime, 2.0, 'REQ-001 failed: settling time exceeded 2.0 s.');
        end

        function testOvershoot(tc)
            [t, omega] = tc.simulate(1);
            info = stepinfo(omega, t, 1);
            tc.verifyLessThan(info.Overshoot, 5, 'REQ-002 failed: overshoot exceeded 5%.');
        end

        function testSteadyStateError(tc)
            [~, omega] = tc.simulate(1);
            tc.verifyLessThan(abs(1 - omega(end)), 0.01, 'REQ-003 failed: steady-state error exceeded 1%.');
        end

        function testZeroInput(tc)
            [~, omega] = tc.simulate(0);
            tc.verifyLessThanOrEqual(max(abs(omega)), 1e-6, 'REQ-004 failed: motor moved with no input.');
        end

        function testActuatorLimit(tc)
            [t, omega, V_cmd] = tc.simulate(1);
            tc.verifyLessThanOrEqual(max(abs(V_cmd)), 12 + 1e-9, 'REQ-005 failed: controller commanded more than 12 V.');
            verifyMotorPlant(tc, t, omega, V_cmd);
        end
    end
end
