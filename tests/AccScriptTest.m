classdef AccScriptTest < matlab.unittest.TestCase
    %REQ-001 to REQ-005 for the MATLAB-only simulation, simulate_acc.

    methods (TestMethodSetup)
        function useScript(tc)
            % MODEL_DIR set: judge the script there. Unset: judge the solution,
            % which only exists on the solution branch.
            folder = getenv('MODEL_DIR');
            if isempty(folder)
                folder = fullfile(fileparts(mfilename('fullpath')), '..', 'examples', ...
                    '02-adaptive-cruise-control', '03-modelling', 'solution');
                tc.assumeTrue(isfile(fullfile(folder, 'simulate_acc.m')) && isempty(getenv('MBD_NO_SOLUTION')), ...
                    'Not attempted: set MODEL_DIR to the folder with your simulate_acc.m.');
            else
                tc.assertTrue(isfile(fullfile(folder, 'simulate_acc.m')), ['No simulate_acc.m in ' folder]);
            end
            tc.applyFixture(matlab.unittest.fixtures.PathFixture(folder));
        end
    end

    methods
        function [t, v, gap, a_cmd] = simulate(tc, v0, v_set, gap0, t_lead, v_lead)
            [t, v, gap, a_cmd] = simulate_acc(v0, v_set, gap0, t_lead, v_lead);
            tc.assertEqual(t(end), t_lead(end), 'AbsTol', 1e-6, 'The simulation must cover the whole lead profile.');
        end
    end

    methods (Test)
        function testReachesSetSpeed(tc)
            [t, v] = tc.simulate(20, 30, 1000, [0 30], [40 40]);
            tc.verifyEqual(v(end), 30, 'AbsTol', 0.5, 'REQ-001 failed: set speed not reached.');
            tc.verifyEqual(t(1), 0, 'AbsTol', 1e-9);
        end

        function testNoSpeedOvershoot(tc)
            [~, v] = tc.simulate(20, 30, 1000, [0 60], [40 40]);
            tc.verifyLessThanOrEqual(max(v), 30.5, 'REQ-002 failed: set speed exceeded.');
        end

        function testKeepsDesiredGap(tc)
            [~, v, gap] = tc.simulate(25, 30, 60, [0 60], [22 22]);
            tc.verifyEqual(gap(end), 5 + 1.5 * v(end), 'AbsTol', 2, 'REQ-003 failed: wrong following gap.');
        end

        function testBrakingLead(tc)
            [t, v, gap] = tc.simulate(25, 30, 42.5, [0 10 15 60], [25 25 15 15]);
            lead = interp1([0 10 15 60], [25 25 15 15], t);
            tc.verifyEqual(gap, 42.5 + cumtrapz(t, lead - v), 'AbsTol', 0.5, ...
                'The gap does not match gap0 and the two speeds.');
            tc.verifyGreaterThan(min(gap), 10, 'REQ-004 failed: came too close to a braking lead.');
        end

        function testAccelerationLimit(tc)
            [t, v, ~, a_cmd] = tc.simulate(30, 30, 20, [0 30], [10 10]);
            tc.verifyGreaterThanOrEqual(min(a_cmd), -3 - 1e-9, 'REQ-005 failed: braking command too large.');
            tc.verifyLessThanOrEqual(max(a_cmd), 2 + 1e-9, 'REQ-005 failed: acceleration command too large.');
            % The vehicle must have received the reported command (0.5 s lag).
            grid = (0:0.01:t(end)).';
            a = lsim(ss(-2, 2, 1, 0), interp1(t, a_cmd, grid), grid);
            tc.verifyEqual(interp1(t, v, grid), 30 + cumtrapz(grid, a), 'AbsTol', 0.2, ...
                'REQ-005 failed: the vehicle did not receive the reported a_cmd.');

            % Far behind a fast lead: the only case that reaches the upper limit.
            [~, ~, ~, a_cmd] = tc.simulate(20, 30, 1000, [0 30], [40 40]);
            tc.verifyLessThanOrEqual(max(a_cmd), 2 + 1e-9, 'REQ-005 failed: acceleration command too large.');
        end
    end
end
