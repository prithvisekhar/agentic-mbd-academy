function modelPath = build_cruise_control(targetDir)
%BUILD_CRUISE_CONTROL Starter: complete the TODO steps to model cruise control.

if nargin < 1 || isempty(targetDir)
    targetDir = pwd;
end

mdl = 'cruise_control';
if bdIsLoaded(mdl)
    if strcmp(get_param(mdl, 'Dirty'), 'on')
        error('starter:unsavedModel', 'Save or close %s first: it has unsaved changes.', mdl);
    end
    close_system(mdl, 0);
end
new_system(mdl);
closeModel = onCleanup(@() close_system(mdl, 0)); % also after an error in a TODO step

% Parameters live in the model workspace. Keep these names: the tests set v_ref.
mws = get_param(mdl, 'ModelWorkspace');
mws.assignin('m', 1000);
mws.assignin('b', 50);
mws.assignin('Kp', 0);
mws.assignin('Ki', 0);
mws.assignin('Fmax', 4000);
mws.assignin('v_ref', 10);

% Interface: two Outports in this order.
add_block('simulink/Sinks/Out1', [mdl '/v'], 'Position', [620, 48, 650, 62]);
add_block('simulink/Sinks/Out1', [mdl '/F_cmd'], 'Position', [620, 128, 650, 142]);

% TODO 1: add the vehicle: m * dv/dt = F - b * v.
% TODO 2: add a PID Controller block as a PI, using Kp and Ki, and tune them above.
% TODO 3: limit the output to [0, Fmax] in the PID block, with an anti-windup method.
% TODO 4: set the solver and StopTime 30.

save_system(mdl, fullfile(targetDir, [mdl '.slx']));
modelPath = fullfile(targetDir, [mdl '.slx']);
end
