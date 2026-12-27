function modelPath = build_motor_speed(targetDir)
%BUILD_MOTOR_SPEED Starter: complete the TODO steps to model the motor and controller.
%   Copy this file into ../traditional or ../agentic, edit it, run it there,
%   then check your model as described on the MIL testing page.

if nargin < 1 || isempty(targetDir)
    targetDir = pwd;
end

modelName = 'motor_speed';
if bdIsLoaded(modelName)
    if strcmp(get_param(modelName, 'Dirty'), 'on')
        error('starter:unsavedModel', 'Save or close %s first: it has unsaved changes.', modelName);
    end
    close_system(modelName, 0);
end
new_system(modelName);
closeModel = onCleanup(@() close_system(modelName, 0)); % also after an error in a TODO step

% Parameters live in the model workspace. Keep these names: the tests use omega_ref.
params = struct('J', 0.01, 'b', 0.1, 'Ke', 0.01, 'Kt', 0.01, 'R', 1.0, 'L', 0.5, ...
    'Kp', 100, 'Ki', 200, 'Kd', 10, 'N', 100, 'Vmax', 12, 'omega_ref', 1.0);
mdlWks = get_param(modelName, 'ModelWorkspace');
names = fieldnames(params);
for k = 1:numel(names)
    mdlWks.assignin(names{k}, params.(names{k}));
end

% Interface: first Outport is the motor speed, second is the voltage command.
add_block('simulink/Sinks/Out1', [modelName '/omega'], 'Position', [530, 108, 560, 122]);
add_block('simulink/Sinks/Out1', [modelName '/V_cmd'], 'Position', [340, 188, 370, 202]);

% TODO 1: add a Step block from 0 to omega_ref at t = 0 and a Subtract for the error.
% TODO 2: add a parallel PID Controller (Kp, Ki, Kd, N), output limited to +/-Vmax
%         with clamping anti-windup.
% TODO 3: add a 'DC Motor Plant' subsystem with the electrical and mechanical equations.
% TODO 4: connect everything with add_line, close the speed loop, wire omega and V_cmd.
% TODO 5: set a variable-step solver (ode45) with MaxStep 0.005 and StopTime 3.

save_system(modelName, fullfile(targetDir, [modelName '.slx']));
modelPath = fullfile(targetDir, [modelName '.slx']);
end
