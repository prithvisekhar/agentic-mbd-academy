function check_toolboxes()
% Lists which core and optional products are installed.
% TODO(verify): confirm product names against the pinned release.
core = {'MATLAB','Simulink','Stateflow','Control System Toolbox','Simulink Test'};
optional = {'Model Predictive Control Toolbox','Automated Driving Toolbox', ...
            'Simscape','Simscape Battery','Embedded Coder','Polyspace Bug Finder'};
v = ver; installed = {v.Name};
fprintf('\n== Core (required) ==\n'); report(core, installed);
fprintf('\n== Optional (Tier 2) ==\n'); report(optional, installed);
end
function report(list, installed)
for k = 1:numel(list)
    if any(strcmp(installed, list{k})), s = 'OK'; else, s = 'MISSING'; end
    fprintf('  %-36s %s\n', list{k}, s);
end
end
