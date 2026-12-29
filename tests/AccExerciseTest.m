classdef AccExerciseTest < matlab.unittest.TestCase
    %The 02 traceability checker and the scenario-test starter.

    methods (TestClassSetup)
        function addTool(tc)
            tc.applyFixture(matlab.unittest.fixtures.PathFixture(tc.example('01-requirements')));
        end
    end

    methods (Test)
        function blankStarterIsNotTraced(tc)
            findings = check_trace(tc.example('01-requirements', 'starter', 'trace_acc.csv'), tc.scriptFolder());
            tc.verifyEqual(unique(findings.Requirement), "REQ-00" + (1:5).');
        end

        function completeTraceHasNoFindings(tc)
            findings = check_trace(tc.trace(tc.links()), tc.scriptFolder());
            tc.verifyEmpty(findings.Problem);
        end

        function missingRequirementIsReported(tc)
            links = tc.links();
            findings = check_trace(tc.trace(links(1:4, :)), tc.scriptFolder());
            tc.verifyEqual(findings.Requirement, "REQ-005");
        end

        function unknownElementIsReported(tc)
            links = tc.links();
            links(2, 2) = "no_such_thing";
            findings = check_trace(tc.trace(links), tc.scriptFolder());
            tc.verifyEqual(findings.Requirement, "REQ-002");
        end

        function unknownTestIsReported(tc)
            links = tc.links();
            links(3, 3) = "AccScriptTest/testNothing";
            findings = check_trace(tc.trace(links), tc.scriptFolder());
            tc.verifyEqual(findings.Requirement, "REQ-003");
        end

        function testThatIgnoresTheRequirementIsReported(tc)
            links = tc.links();
            links(4, 3) = "AccScriptTest/testReachesSetSpeed";
            findings = check_trace(tc.trace(links), tc.scriptFolder());
            tc.verifyEqual(findings.Requirement, "REQ-004");
        end

        function unknownRequirementIsReported(tc)
            links = [tc.links(); "REQ-099", "v_set", "AccScriptTest/testReachesSetSpeed"];
            findings = check_trace(tc.trace(links), tc.scriptFolder());
            tc.verifyTrue(any(findings.Requirement == "REQ-099"));
        end

        function blockInTheModelIsFound(tc)
            links = tc.links();
            links(:, 2) = "gap";
            findings = check_trace(tc.trace(links), tc.example('03-modelling', 'starter'));
            tc.verifyEmpty(findings.Problem);
            tc.verifyFalse(bdIsLoaded('acc_follow'));
        end

        function untouchedScenarioStarterDoesNotPass(tc)
            tc.applyFixture(matlab.unittest.fixtures.EnvironmentVariableFixture( ...
                'MODEL_DIR', tc.example('03-modelling', 'starter')));
            results = runtests(tc.example('04-mil', 'starter', 'AccScenarioTest.m'));
            tc.verifyTrue(any([results.Failed]));
        end
    end

    methods
        function path = example(~, varargin)
            path = fullfile(fileparts(mfilename('fullpath')), '..', 'examples', ...
                '02-adaptive-cruise-control', varargin{:});
        end

        function folder = scriptFolder(tc)
            folder = tc.applyFixture(matlab.unittest.fixtures.TemporaryFolderFixture).Folder;
            writelines("a = v_set;", fullfile(folder, 'simulate_acc.m'));
        end

        function links = links(~)
            tests = "AccScriptTest/" + ["testReachesSetSpeed"; "testNoSpeedOvershoot"; ...
                "testKeepsDesiredGap"; "testBrakingLead"; "testAccelerationLimit"];
            links = ["REQ-00" + (1:5).', repmat("v_set", 5, 1), tests];
        end

        function file = trace(tc, links)
            folder = tc.applyFixture(matlab.unittest.fixtures.TemporaryFolderFixture).Folder;
            file = fullfile(folder, 'trace.csv');
            writetable(array2table(links, 'VariableNames', {'Requirement', 'ModelElement', 'Test'}), file);
        end
    end
end
