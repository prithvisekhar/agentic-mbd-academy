classdef MotorV2ToolsTest < matlab.unittest.TestCase
    %Tools for example 01 phases 06-09. All data here is synthetic.

    methods (TestClassSetup)
        function addTools(tc)
            root = fullfile(fileparts(mfilename('fullpath')), '..', 'examples', '01-motor-control');
            for phase = {'06-sil', '07-static-analysis', '08-hil', '09-evidence-pack'}
                tc.applyFixture(matlab.unittest.fixtures.PathFixture(fullfile(root, phase{1})));
            end
        end
    end

    methods (Test)
        function identicalRunsAreEquivalent(tc)
            t = (0:0.01:1).';
            r = compare_runs(t, sin(t), t, sin(t), 1e-6);
            tc.verifyTrue(r.pass);
        end

        function differentRunsAreNotEquivalent(tc)
            t = (0:0.01:1).';
            r = compare_runs(t, sin(t), t, sin(t) + 0.01, 1e-3);
            tc.verifyFalse(r.pass);
            tc.verifyEqual(r.maxError, 0.01, 'AbsTol', 1e-9);
        end

        function shorterRunIsNotEquivalent(tc)
            t = (0:0.01:1).';
            r = compare_runs(t, sin(t), t(1:50), sin(t(1:50)), 1e-3);
            tc.verifyFalse(r.pass);
        end

        function goodHilLogPasses(tc)
            t = (0:0.01:3).';
            r = analyse_hil_log(tc.writeLog(t, 1 - exp(-t / 0.3), 10 * ones(size(t))), 1);
            tc.verifyTrue(r.pass);
        end

        function overVoltageHilLogFails(tc)
            t = (0:0.01:3).';
            r = analyse_hil_log(tc.writeLog(t, 1 - exp(-t / 0.3), 13 * ones(size(t))), 1);
            tc.verifyFalse(r.pass);
        end

        function shortHilLogFails(tc)
            t = (0:0.01:1.5).';
            r = analyse_hil_log(tc.writeLog(t, 1 - exp(-t / 0.1), 10 * ones(size(t))), 1);
            tc.verifyFalse(r.pass);
        end

        function steadyStateErrorIsJudgedAtThreeSeconds(tc)
            t = (0:0.01:10).';
            omega = (1 - exp(-t / 0.3)) .* (0.985 + 0.015 * (t > 3.5));
            r = analyse_hil_log(tc.writeLog(t, omega, 10 * ones(size(t))), 1);
            tc.verifyFalse(r.pass);
        end

        function hilLogWithAGapFails(tc)
            t = [0:0.01:1.8, 2.5:0.01:3].';
            r = analyse_hil_log(tc.writeLog(t, 1 - exp(-t / 0.3), 10 * ones(size(t))), 1);
            tc.verifyFalse(r.pass);
        end

        function hilLogWithABlankValueFails(tc)
            t = (0:0.01:3).';
            V_cmd = 10 * ones(size(t));
            V_cmd(50) = NaN;
            r = analyse_hil_log(tc.writeLog(t, 1 - exp(-t / 0.3), V_cmd), 1);
            tc.verifyFalse(r.pass);
        end

        function codeCheckOfNoFilesIsAnError(tc)
            folder = tc.applyFixture(matlab.unittest.fixtures.TemporaryFolderFixture).Folder;
            tc.verifyError(@() run_code_checks(folder), 'codecheck:noFiles');
        end

        function codeCheckReportsAProblem(tc)
            folder = tc.applyFixture(matlab.unittest.fixtures.TemporaryFolderFixture).Folder;
            writelines(["function y = bad(x)"; "unused = 1"; "y = x"; "end"], fullfile(folder, 'bad.m'));
            findings = run_code_checks(folder);
            tc.verifyGreaterThan(height(findings), 0);
        end

        function evidencePackRecordsFailures(tc)
            folder = tc.applyFixture(matlab.unittest.fixtures.TemporaryFolderFixture).Folder;
            report = fullfile(folder, 'evidence.md');
            make_evidence_pack(report, folder);   % the folder has no model or script
            text = fileread(report);
            tc.verifyTrue(contains(text, 'FAIL'));
            tc.verifyFalse(contains(text, '| PASS |'));
        end
    end

    methods
        function file = writeLog(tc, t, omega, V_cmd)
            folder = tc.applyFixture(matlab.unittest.fixtures.TemporaryFolderFixture).Folder;
            file = fullfile(folder, 'log.csv');
            writetable(table(t, omega, V_cmd), file);
        end
    end
end
