function findings = check_trace(traceFile, modelDir)
%CHECK_TRACE Check requirement links to the model and to tests (02 ACC).
%   traceFile is a CSV: Requirement, ModelElement, Test.
%   ModelElement is a block name in acc_follow.slx, or text from simulate_acc.m,
%   found in modelDir. Test is "ClassName/methodName", from tests/ or from
%   04-mil/<track>, where <track> is the name of modelDir.
%   It checks that the links exist. Whether they make sense is for a person to judge.

example = fileparts(fileparts(mfilename('fullpath')));
[~, track] = fileparts(modelDir);
testDirs = {fullfile(example, '..', '..', 'tests'), fullfile(example, '04-mil', track)};
ids = regexp(fileread(fullfile(example, '01-requirements', 'README.md')), ...
    '\|\s*(REQ-\d+)\s*\|', 'tokens');
ids = unique(string([ids{:}]));

opts = detectImportOptions(traceFile, 'Delimiter', ',');
opts = setvartype(opts, 'string');
links = readtable(traceFile, opts);

code = '';
if isfile(fullfile(modelDir, 'simulate_acc.m'))
    code = fileread(fullfile(modelDir, 'simulate_acc.m'));
end
mdl = 'acc_follow';
slx = fullfile(modelDir, [mdl '.slx']);
if isfile(slx) && ~bdIsLoaded(mdl)
    load_system(slx);
    closeModel = onCleanup(@() close_system(mdl, 0));
end

Requirement = strings(0, 1);
Problem = strings(0, 1);
for id = ids
    if ~any(links.Requirement == id)
        report(id, "not traced");
    end
end
for k = 1:height(links)
    id = links.Requirement(k);
    element = links.ModelElement(k);
    test = links.Test(k);
    if ~any(ids == id)
        report(id, "unknown requirement");
        continue
    end
    if ismissing(element) || element == ""
        report(id, "no model element");
    elseif ~contains(code, element) && ~isBlock(element)
        report(id, "model element not found: " + element);
    end
    if ismissing(test) || test == ""
        report(id, "no test");
    else
        body = testBody(test);
        if body == ""
            report(id, "test not found: " + test);
        elseif ~contains(body, id)
            report(id, "test never mentions this requirement: " + test);
        end
    end
end
findings = table(Requirement, Problem);

    function report(id, problem)
        Requirement(end + 1, 1) = id;
        Problem(end + 1, 1) = problem;
    end

    function found = isBlock(name)
        found = bdIsLoaded(mdl) && ~isempty(find_system(mdl, 'LookUnderMasks', 'all', ...
            'FollowLinks', 'on', 'Type', 'block', 'Name', char(name)));
    end

    function body = testBody(name)
        body = "";
        parts = split(name, "/");
        if numel(parts) ~= 2
            return
        end
        for folder = testDirs
            file = fullfile(folder{1}, parts(1) + ".m");
            if isfile(file)
                body = string(regexp(fileread(file), ...
                    "function\s+" + parts(2) + "\s*\(.*?(?=\n\s*function\s|$)", 'match', 'once'));
                return
            end
        end
    end
end
