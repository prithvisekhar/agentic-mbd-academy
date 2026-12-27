function modelPath = build_rc_plant(targetDir)
%BUILD_RC_PLANT Starter: complete the TODO steps to model the RC circuit.
%   Copy this file into ../traditional or ../agentic, edit it, run it there,
%   then check your model as described on the MIL testing page.

if nargin < 1 || isempty(targetDir)
    targetDir = pwd;
end

modelName = 'rc_plant';
if bdIsLoaded(modelName)
    if strcmp(get_param(modelName, 'Dirty'), 'on')
        error('starter:unsavedModel', 'Save or close %s first: it has unsaved changes.', modelName);
    end
    close_system(modelName, 0);
end
new_system(modelName);
closeModel = onCleanup(@() close_system(modelName, 0)); % also after an error in a TODO step

% Parameters live in the model workspace. Keep these names: the tests use them.
mdlWks = get_param(modelName, 'ModelWorkspace');
mdlWks.assignin('R', 10e3);
mdlWks.assignin('C', 100e-6);
mdlWks.assignin('V_in', 5);

% Interface: the first Outport is the capacitor voltage.
add_block('simulink/Sinks/Out1', [modelName '/V_c'], 'Position', [440, 98, 470, 112]);

% TODO 1: add a Step block from 0 to V_in at t = 0.
% TODO 2: add Subtract, Gain (1/(R*C)) and Integrator (initial condition 0).
% TODO 3: connect them with add_line, including the feedback to Subtract, and wire V_c.
% TODO 4: set a variable-step solver (ode45) with MaxStep 0.01 and StopTime 5.

save_system(modelName, fullfile(targetDir, [modelName '.slx']));
modelPath = fullfile(targetDir, [modelName '.slx']);
end
