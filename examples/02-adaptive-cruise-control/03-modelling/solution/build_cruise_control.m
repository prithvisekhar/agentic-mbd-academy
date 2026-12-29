function modelPath = build_cruise_control(targetDir)
%BUILD_CRUISE_CONTROL Build cruise_control.slx.

if nargin < 1 || isempty(targetDir)
    targetDir = pwd;
end

mdl = 'cruise_control';
if bdIsLoaded(mdl)
    if strcmp(get_param(mdl, 'Dirty'), 'on')
        error('solution:unsavedModel', 'Save or close %s first: it has unsaved changes.', mdl);
    end
    close_system(mdl, 0);
end
new_system(mdl);
closeModel = onCleanup(@() close_system(mdl, 0)); % also after an error

mws = get_param(mdl, 'ModelWorkspace');
mws.assignin('m', 1000);
mws.assignin('b', 50);
mws.assignin('Kp', 800);
mws.assignin('Ki', 160);
mws.assignin('Fmax', 4000);
mws.assignin('v_ref', 10);

add_block('simulink/Sinks/Out1', [mdl '/v'], 'Position', [620, 48, 650, 62]);
add_block('simulink/Sinks/Out1', [mdl '/F_cmd'], 'Position', [620, 128, 650, 142]);
add_block('simulink/Sources/Constant', [mdl '/Target speed'], 'Value', 'v_ref');
add_block('simulink/Math Operations/Sum', [mdl '/Speed error'], 'Inputs', '+-');
add_block('simulink/Continuous/PID Controller', [mdl '/PI'], 'Controller', 'PI', 'P', 'Kp', 'I', 'Ki', ...
    'LimitOutput', 'on', 'UpperSaturationLimit', 'Fmax', 'LowerSaturationLimit', '0', 'AntiWindupMode', 'clamping');
add_block('simulink/Math Operations/Sum', [mdl '/Net force'], 'Inputs', '+-');
add_block('simulink/Math Operations/Gain', [mdl '/Inverse mass'], 'Gain', '1/m');
add_block('simulink/Continuous/Integrator', [mdl '/Speed']);
add_block('simulink/Math Operations/Gain', [mdl '/Drag'], 'Gain', 'b');

wires = {'Target speed/1', 'Speed error/1'; 'Speed/1', 'Speed error/2'; 'Speed error/1', 'PI/1'
    'PI/1', 'Net force/1'; 'Drag/1', 'Net force/2'; 'Net force/1', 'Inverse mass/1'
    'Inverse mass/1', 'Speed/1'; 'Speed/1', 'Drag/1'; 'Speed/1', 'v/1'; 'PI/1', 'F_cmd/1'};
for k = 1:size(wires, 1)
    add_line(mdl, wires{k, 1}, wires{k, 2}, 'autorouting', 'on');
end
set_param(mdl, 'SolverType', 'Fixed-step', 'Solver', 'ode4', 'FixedStep', '0.01', 'StopTime', '30');
Simulink.BlockDiagram.arrangeSystem(mdl);

save_system(mdl, fullfile(targetDir, [mdl '.slx']));
modelPath = fullfile(targetDir, [mdl '.slx']);
end
