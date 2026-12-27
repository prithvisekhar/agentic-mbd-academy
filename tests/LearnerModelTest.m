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

        function unlimitedMotorModelIsRejected(tc)
            modelDir = tc.emptyModelDir();
            tc.addModellingPath('01-motor-control');
            build_motor_speed(modelDir, struct('Vmax', 2000));
            close_system('motor_speed', 0);

            results = tc.runSuite('MotorControlMilTest.m', modelDir);

            tc.verifyTrue(tc.failed(results, 'testActuatorLimit'));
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

        function noModelAndNoSolutionIsSkipped(tc)
            % MBD_NO_SOLUTION stands in for the exercise branch, which has no solution folder.
            tc.applyFixture(matlab.unittest.fixtures.EnvironmentVariableFixture( ...
                'MBD_NO_SOLUTION', '1'));
            for suite = {'MotorControlMilTest.m', 'RcCircuitMilTest.m'}
                results = tc.runSuite(suite{1}, '');

                tc.verifyTrue(all([results.Incomplete]));
                tc.verifyFalse(any([results.Failed]));
            end
        end

        function missingModelFailsInsteadOfUsingReference(tc)
            results = tc.runSuite('MotorControlMilTest.m', tc.emptyModelDir());

            tc.verifyFalse(any([results.Passed]));
        end

        function buildersIgnoreBaseWorkspaceVariables(tc)
            % A learner's own R or C must not leak into the reference models.
            tc.addModellingPath('00-warmup-rc-circuit');
            tc.addModellingPath('01-motor-control');
            for name = {'R', 'C'}
                tc.shadowInBase(name{1});
            end

            build_motor_speed(tc.emptyModelDir());
            close_system('motor_speed', 0);
            build_rc_plant(tc.emptyModelDir());
            close_system('rc_plant', 0);
        end
    end

    methods
        function shadowInBase(tc, name)
            if evalin('base', ['exist(''' name ''', ''var'')'])
                tc.addTeardown(@assignin, 'base', name, evalin('base', name));
            else
                tc.addTeardown(@evalin, 'base', ['clear ' name]);
            end
            assignin('base', name, "not a number");
        end

        function folder = emptyModelDir(tc)
            fixture = tc.applyFixture(matlab.unittest.fixtures.TemporaryFolderFixture);
            folder = fixture.Folder;
        end

        function addModellingPath(tc, example)
            folder = fullfile(fileparts(mfilename('fullpath')), '..', 'examples', ...
                example, '03-modelling', 'solution');
            tc.assumeTrue(isfolder(folder), 'Needs the solution builders (solution branch).');
            tc.applyFixture(matlab.unittest.fixtures.PathFixture(folder));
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
