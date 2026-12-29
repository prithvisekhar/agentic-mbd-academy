function findings = run_code_checks(folder)
%RUN_CODE_CHECKS List MATLAB Code Analyzer findings for every .m file under folder.
%   This checks MATLAB source only. It does not check generated C code.

files = dir(fullfile(folder, '**', '*.m'));
if isempty(files)
    error('codecheck:noFiles', 'No .m files found in %s. Nothing was checked.', folder);
end
File = strings(0, 1); Line = zeros(0, 1); Id = strings(0, 1); Message = strings(0, 1);
for k = 1:numel(files)
    path = fullfile(files(k).folder, files(k).name);
    for issue = checkcode(path, '-id').'
        File(end + 1, 1) = path; %#ok<AGROW>
        Line(end + 1, 1) = issue.line(1); %#ok<AGROW>
        Id(end + 1, 1) = issue.id; %#ok<AGROW>
        Message(end + 1, 1) = issue.message; %#ok<AGROW>
    end
end
findings = table(File, Line, Id, Message);
end
