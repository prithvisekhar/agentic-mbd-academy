classdef RcCircuitScriptTest < matlab.unittest.TestCase
    %REQ-001 to REQ-003 for the MATLAB-only simulation, simulate_rc.

    methods (TestMethodSetup)
        function useScript(tc)
            % MODEL_DIR set: judge the script there. Unset: judge the solution,
            % which only exists on the solution branch.
            folder = getenv('MODEL_DIR');
            if isempty(folder)
                folder = fullfile(fileparts(mfilename('fullpath')), '..', 'examples', ...
                    '00-warmup-rc-circuit', '03-modelling', 'solution');
                tc.assumeTrue(isfile(fullfile(folder, 'simulate_rc.m')) && isempty(getenv('MBD_NO_SOLUTION')), ...
                    'Not attempted: set MODEL_DIR to the folder with your simulate_rc.m.');
            else
                tc.assertTrue(isfile(fullfile(folder, 'simulate_rc.m')), ['No simulate_rc.m in ' folder]);
            end
            tc.applyFixture(matlab.unittest.fixtures.PathFixture(folder));
        end
    end

    methods
        function [t, V_c] = simulate(tc, V_in)
            [t, V_c] = simulate_rc(V_in);
            tc.assertEqual(t(end), 5, 'AbsTol', 1e-6, 'The simulation must cover 0 to 5 s.');
        end
    end

    methods (Test)
        function testTimeConstant(tc)
            [t, V_c] = tc.simulate(5);
            tc.verifyEqual(interp1(t, V_c, 1), 5 * (1 - exp(-1)), 'AbsTol', 0.1, ...
                'REQ-001 failed: V_c(tau) did not match 63.2% of V_in.');
        end

        function testSteadyState(tc)
            [t, V_c] = tc.simulate(5);
            tc.verifyEqual(interp1(t, V_c, 5), 5, 'RelTol', 0.02, ...
                'REQ-002 failed: V_c(5*tau) did not settle within tolerance.');
        end

        function testZeroInput(tc)
            [~, V_c] = tc.simulate(0);
            tc.verifyLessThanOrEqual(max(abs(V_c)), 1e-3, ...
                'REQ-003 failed: V_c moved with no input.');
        end
    end
end
