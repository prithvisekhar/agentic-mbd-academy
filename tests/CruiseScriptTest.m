classdef CruiseScriptTest < matlab.unittest.TestCase
    %CC-001 to CC-004 for the MATLAB-only simulation, simulate_cruise.

    methods (TestMethodSetup)
        function useScript(tc)
            % MODEL_DIR set: judge the script there. Unset: judge the solution,
            % which only exists on the solution branch.
            folder = getenv('MODEL_DIR');
            if isempty(folder)
                folder = fullfile(fileparts(mfilename('fullpath')), '..', 'examples', ...
                    '02-adaptive-cruise-control', '03-modelling', 'solution');
                tc.assumeTrue(isfile(fullfile(folder, 'simulate_cruise.m')) && isempty(getenv('MBD_NO_SOLUTION')), ...
                    'Not attempted: set MODEL_DIR to the folder with your simulate_cruise.m.');
            else
                tc.assertTrue(isfile(fullfile(folder, 'simulate_cruise.m')), ['No simulate_cruise.m in ' folder]);
            end
            tc.applyFixture(matlab.unittest.fixtures.PathFixture(folder));
        end
    end

    methods
        function [t, v, F_cmd] = simulate(tc, v_ref, t_end)
            [t, v, F_cmd] = simulate_cruise(v_ref, t_end);
            tc.assertEqual(t(end), t_end, 'AbsTol', 1e-6, 'The simulation must run to t_end.');
        end
    end

    methods (Test)
        function testRiseTime(tc)
            [t, v] = tc.simulate(10, 30);
            t10 = t(find(v >= 1, 1));
            t90 = t(find(v >= 9, 1));
            tc.assertNotEmpty(t90, 'CC-001 failed: never reached 90 % of the target.');
            tc.verifyLessThan(t90 - t10, 5, 'CC-001 failed: rise time too long.');
        end

        function testOvershoot(tc)
            for v_ref = [10 30]
                [~, v] = tc.simulate(v_ref, 30);
                tc.verifyLessThan(max(v), 1.1 * v_ref, 'CC-002 failed: overshoot of 10 % or more.');
            end
        end

        function testSteadyStateError(tc)
            for v_ref = [10 30]
                [~, v] = tc.simulate(v_ref, 30);
                tc.verifyEqual(v(end), v_ref, 'RelTol', 0.02, 'CC-003 failed: not within 2 % at 30 s.');
            end
        end

        function testForceLimit(tc)
            % A large step up and a step to rest reach both limits.
            for v_ref = [30 0]
                [~, ~, F_cmd] = tc.simulate(v_ref, 30);
                tc.verifyGreaterThanOrEqual(min(F_cmd), 0 - 1e-9, 'CC-004 failed: negative drive force.');
                tc.verifyLessThanOrEqual(max(F_cmd), 4000 + 1e-9, 'CC-004 failed: drive force above 4000 N.');
            end
        end
    end
end
