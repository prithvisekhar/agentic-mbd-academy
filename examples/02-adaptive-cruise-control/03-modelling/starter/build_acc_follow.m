function modelPath = build_acc_follow(targetDir)
%BUILD_ACC_FOLLOW Starter: complete the TODO steps to model adaptive cruise control.

if nargin < 1 || isempty(targetDir)
    targetDir = pwd;
end

mdl = 'acc_follow';
if bdIsLoaded(mdl)
    if strcmp(get_param(mdl, 'Dirty'), 'on')
        error('starter:unsavedModel', 'Save or close %s first: it has unsaved changes.', mdl);
    end
    close_system(mdl, 0);
end
new_system(mdl);
closeModel = onCleanup(@() close_system(mdl, 0)); % also after an error in a TODO step

% Scenario inputs live in the model workspace. Keep these names: the tests set them.
mws = get_param(mdl, 'ModelWorkspace');
mws.assignin('v0', 25);
mws.assignin('v_set', 30);
mws.assignin('gap0', 60);
mws.assignin('t_lead', [0 60]);
mws.assignin('v_lead', [22 22]);

% Interface: three Outports in this order.
add_block('simulink/Sinks/Out1', [mdl '/v'], 'Position', [520, 48, 550, 62]);
add_block('simulink/Sinks/Out1', [mdl '/gap'], 'Position', [520, 128, 550, 142]);
add_block('simulink/Sinks/Out1', [mdl '/a_cmd'], 'Position', [520, 208, 550, 222]);

% TODO 1: add a Clock and a 1-D Lookup Table that gives the lead speed from t_lead and v_lead.
% TODO 2: add a MATLAB Function block for the mode logic, with a Unit Delay for the previous mode.
% TODO 3: add three Discrete-Time Integrators: acceleration (0.5 s lag), speed (v0) and gap (gap0).
% TODO 4: set a fixed-step discrete solver with step 0.01 and StopTime 60.

save_system(mdl, fullfile(targetDir, [mdl '.slx']));
modelPath = fullfile(targetDir, [mdl '.slx']);
end
