classdef BtmsScriptTest < matlab.unittest.TestCase
    %REQ-001 to REQ-005 for the MATLAB-only simulation, simulate_btms.

    methods (TestMethodSetup)
        function useScript(tc)
            % MODEL_DIR set: judge the script there. Unset: judge the solution,
            % which only exists on the solution branch.
            folder = getenv('MODEL_DIR');
            if isempty(folder)
                folder = fullfile(fileparts(mfilename('fullpath')), '..', 'examples', ...
                    '03-battery-thermal-mgmt', '03-modelling', 'solution');
                tc.assumeTrue(isfile(fullfile(folder, 'simulate_btms.m')) && isempty(getenv('MBD_NO_SOLUTION')), ...
                    'Not attempted: set MODEL_DIR to the folder with your simulate_btms.m.');
            else
                tc.assertTrue(isfile(fullfile(folder, 'simulate_btms.m')), ['No simulate_btms.m in ' folder]);
            end
            tc.applyFixture(matlab.unittest.fixtures.PathFixture(folder));
        end
    end

    methods
        function [t, T, mode] = simulate(tc, T0, T_amb, q_load, t_end, t_fault)
            [t, T, mode] = simulate_btms(T0, T_amb, q_load, t_end, t_fault);
            tc.assertEqual(t(end), t_end, 'AbsTol', 1e-6, 'The simulation must run to t_end.');
        end
    end

    methods (Test)
        function testCoolsUnderLoad(tc)
            [~, T, mode] = tc.simulate(25, 25, 100, 7200, Inf);
            tc.verifyLessThanOrEqual(max(T), 36, 'REQ-001 failed: battery too hot.');
            tc.verifyTrue(any(mode == 1), 'REQ-001 failed: the cooler never ran.');
        end

        function testHeatsWhenCold(tc)
            [t, T] = tc.simulate(0, 0, 0, 3600, Inf);
            tc.verifyGreaterThanOrEqual(max(T(t <= 1800)), 10, 'REQ-002 failed: battery stayed cold.');
        end

        function testNoChatter(tc)
            for c = [25 25 100; 0 0 0].'
                [t, ~, mode] = tc.simulate(c(1), c(2), c(3), 7200, Inf);
                changes = t([false; diff(mode) ~= 0]);
                tc.verifyGreaterThanOrEqual(min([diff(changes); Inf]), 60, 'REQ-003 failed: mode chatter.');
            end
        end

        function testOnlyKnownModes(tc)
            % One mode number drives both actuators, so they cannot be on together.
            [~, ~, mode] = tc.simulate(25, 25, 100, 7200, Inf);
            tc.verifyTrue(all(ismember(mode, 0:3)), 'REQ-004 failed: unknown mode.');
        end

        function testActuatorsFollowMode(tc)
            % The temperature must be the one the reported mode produces.
            for c = [25 25 100 7200; 0 0 0 3600].'
                [t, T, mode] = tc.simulate(c(1), c(2), c(3), c(4), Inf);
                q = 200 * (mode == 2) - 300 * (mode == 1) + c(3) - 5 * (T - c(2));
                expected = T(1) + [0; cumsum(q(1:end-1) .* diff(t))] / 5000;
                tc.verifyEqual(T, expected, 'AbsTol', 0.5, ...
                    'REQ-004 failed: heater or cooler does not match the mode.');
            end
        end

        function testSensorFaultLatches(tc)
            % The fault arrives while the cooler is running.
            [t, T, mode] = tc.simulate(40, 25, 0, 1200, 60);
            tc.verifyTrue(all(mode(t >= 61) == 3), 'REQ-005 failed: fault not detected.');
            tc.verifyLessThan(T(end), T(t == 60), 'REQ-005 failed: temperature should only drift to ambient.');
            tc.verifyGreaterThan(T(end), 25, 'REQ-005 failed: cooler still running in Fault.');

            % The reading comes back into range as the battery drifts to ambient.
            [~, ~, mode] = tc.simulate(95, 25, 0, 1200, Inf);
            tc.verifyTrue(all(mode == 3), 'REQ-005 failed: fault did not latch.');
        end
    end
end
