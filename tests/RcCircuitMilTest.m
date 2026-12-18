classdef RcCircuitMilTest < matlab.unittest.TestCase
    %MIL tests for Example 00: first-order RC circuit (REQ-001 to REQ-003).

    properties
        TempDir
        ModelName = 'rc_plant'
        R = 10e3
        C = 100e-6
        V_in = 5
    end

    methods (TestClassSetup)
        function addModellingFolderToPath(tc)
            modellingDir = fullfile(fileparts(mfilename('fullpath')), ...
                '..', 'examples', '00-warmup-rc-circuit', '03-modelling');
            tc.applyFixture(matlab.unittest.fixtures.PathFixture(modellingDir));
        end
    end

    methods (TestMethodSetup)
        function buildModel(tc)
            tc.TempDir = tempname;
            mkdir(tc.TempDir);
            build_rc_plant(tc.TempDir, tc.R, tc.C, tc.V_in);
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
        function testTimeConstant(tc)
            % REQ-001: V_c(tau) = V_in * (1 - exp(-1)) within +/- 2% of V_in
            tau = tc.R * tc.C;
            out = sim(tc.ModelName, 'StopTime', num2str(5 * tau));
            vcAtTau = interp1(out.tout, out.yout(:, 1), tau);
            expected = tc.V_in * (1 - exp(-1));
            tc.verifyEqual(vcAtTau, expected, 'AbsTol', 0.02 * tc.V_in, ...
                'REQ-001 failed: V_c(tau) did not match 63.2% of V_in.');
        end

        function testSteadyState(tc)
            % REQ-002: V_c(5*tau) within +/- 2% of V_in (analytical: 1 - exp(-5))
            tau = tc.R * tc.C;
            out = sim(tc.ModelName, 'StopTime', num2str(5 * tau));
            vcEnd = out.yout(end, 1);
            expected = tc.V_in * (1 - exp(-5));
            tc.verifyEqual(vcEnd, expected, 'AbsTol', 0.02 * tc.V_in, ...
                'REQ-002 failed: V_c(5*tau) did not settle within tolerance.');
        end

        function testZeroInput(tc)
            % REQ-003: With V_in = 0 V and V_c(0) = 0 V, V_c stays 0 V +/- 1 mV
            mdlWks = get_param(tc.ModelName, 'ModelWorkspace');
            mdlWks.assignin('V_in', 0);
            out = sim(tc.ModelName, 'StopTime', '5');
            tc.verifyLessThanOrEqual(max(abs(out.yout(:, 1))), 1e-3, ...
                'REQ-003 failed: V_c drifted under zero input.');
        end
    end
end
