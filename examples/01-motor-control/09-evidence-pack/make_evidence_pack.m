function results = make_evidence_pack(reportFile, modelDir)
%MAKE_EVIDENCE_PACK Run the motor requirement tests on modelDir and write a Markdown report.

tests = fullfile(fileparts(mfilename('fullpath')), '..', '..', '..', 'tests');
previous = getenv('MODEL_DIR');
restore = onCleanup(@() setenv('MODEL_DIR', previous));
setenv('MODEL_DIR', modelDir);
results = runtests({fullfile(tests, 'MotorControlMilTest.m'), fullfile(tests, 'MotorControlScriptTest.m')});

lines = ["# Evidence pack - 01 Motor control"; ""; ...
    "Generated: " + string(datetime('now', 'Format', 'yyyy-MM-dd HH:mm')); ...
    "MATLAB: " + version; "Folder judged: " + modelDir; ""; ...
    "| Test | Result |"; "|---|---|"];
for k = 1:numel(results)
    status = "FAIL";
    if results(k).Passed
        status = "PASS";
    end
    lines(end + 1, 1) = "| " + results(k).Name + " | " + status + " |"; %#ok<AGROW>
end
lines = [lines; ""; "Not covered here: code generation, SIL, static analysis of C code, HIL."];
writelines(lines, reportFile);
end
