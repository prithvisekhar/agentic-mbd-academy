function modelPath = build_btms_control(targetDir)
%BUILD_BTMS_CONTROL Starter: complete the TODO steps to model battery thermal management.

if nargin < 1 || isempty(targetDir)
    targetDir = pwd;
end

mdl = 'btms_control';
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
mws.assignin('T0', 25);
mws.assignin('T_amb', 25);
mws.assignin('q_load', 100);
mws.assignin('t_fault', Inf);

% Interface: temperature first, then mode (0 Off, 1 Cooling, 2 Heating, 3 Fault).
add_block('simulink/Sinks/Out1', [mdl '/T'], 'Position', [520, 48, 550, 62]);
add_block('simulink/Sinks/Out1', [mdl '/mode'], 'Position', [520, 128, 550, 142]);

% TODO 1: add a Digital Clock and Constants for T_amb, q_load and t_fault.
% TODO 2: add a MATLAB Function block for the modes, with a Unit Delay for the previous mode.
% TODO 3: add the thermal model with a Discrete-Time Integrator (initial condition T0).
% TODO 4: set a fixed-step discrete solver with step 1 and StopTime 7200.

save_system(mdl, fullfile(targetDir, [mdl '.slx']));
modelPath = fullfile(targetDir, [mdl '.slx']);
end
