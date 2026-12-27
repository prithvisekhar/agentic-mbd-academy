classdef LearnerModelTest < matlab.unittest.TestCase
    %Checks that MODEL_DIR makes the MIL tests judge the model in that folder.

    methods (Test)
        function faultyMotorModelIsRejected(tc)
            modelDir = tc.emptyModelDir();
            tc.addModellingPath('01-motor-control');
            build_motor_speed(modelDir, struct('Ki', 0));
            close_system('motor_speed', 0);

            results = tc.runSuite('MotorControlMilTest.m', modelDir);

            tc.verifyTrue(tc.failed(results, 'testSteadyStateError'));
            tc.verifyFalse(tc.failed(results, 'testZeroInput'));
        end

        function goodRcModelPassesWithoutDataLoggingSettings(tc)
            modelDir = tc.emptyModelDir();
            tc.addModellingPath('00-warmup-rc-circuit');
            file = build_rc_plant(modelDir);
            set_param('rc_plant', 'SaveOutput', 'off', 'SaveTime', 'off', ...
                'ReturnWorkspaceOutputs', 'off');
            save_system('rc_plant', file);
            close_system('rc_plant', 0);

            results = tc.runSuite('RcCircuitMilTest.m', modelDir);

            tc.verifyTrue(all([results.Passed]));
        end

        function missingModelFailsInsteadOfUsingReference(tc)
            results = tc.runSuite('MotorControlMilTest.m', tc.emptyModelDir());

            tc.verifyFalse(any([results.Passed]));
        end
    end

    methods
        function folder = emptyModelDir(tc)
            fixture = tc.applyFixture(matlab.unittest.fixtures.TemporaryFolderFixture);
            folder = fixture.Folder;
        end

        function addModellingPath(tc, example)
            tc.applyFixture(matlab.unittest.fixtures.PathFixture(fullfile( ...
                fileparts(mfilename('fullpath')), '..', 'examples', example, '03-modelling')));
        end

        function results = runSuite(tc, file, modelDir)
            tc.applyFixture(matlab.unittest.fixtures.EnvironmentVariableFixture( ...
                'MODEL_DIR', modelDir));
            results = runtests(fullfile(fileparts(mfilename('fullpath')), file));
        end

        function tf = failed(~, results, testName)
            tf = results(endsWith({results.Name}, ['/' testName])).Failed;
        end
    end
end
