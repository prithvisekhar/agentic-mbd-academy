function modelPath = build_acc_follow(targetDir)
%BUILD_ACC_FOLLOW Build acc_follow.slx.

if nargin < 1 || isempty(targetDir)
    targetDir = pwd;
end

mdl = 'acc_follow';
if bdIsLoaded(mdl)
    if strcmp(get_param(mdl, 'Dirty'), 'on')
        error('solution:unsavedModel', 'Save or close %s first: it has unsaved changes.', mdl);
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

add_block('simulink/Sources/Digital Clock', [mdl '/Clock'], 'SampleTime', '0.01');
add_block('simulink/Lookup Tables/1-D Lookup Table', [mdl '/Lead speed'], ...
    'BreakpointsForDimension1', 't_lead', 'Table', 'v_lead', 'ExtrapMethod', 'Clip');
add_block('simulink/User-Defined Functions/MATLAB Function', [mdl '/Mode logic']);
chart = find(sfroot, '-isa', 'Stateflow.EMChart', 'Path', [mdl '/Mode logic']);
chart.Script = modeLogic();
add_block('simulink/Discrete/Unit Delay', [mdl '/Previous mode'], 'SampleTime', '0.01', 'InitialCondition', '0');
integrator = 'simulink/Discrete/Discrete-Time Integrator';
add_block(integrator, [mdl '/Acceleration'], 'SampleTime', '0.01', 'InitialCondition', '0');
add_block(integrator, [mdl '/Speed'], 'SampleTime', '0.01', 'InitialCondition', 'v0');
add_block(integrator, [mdl '/Gap'], 'SampleTime', '0.01', 'InitialCondition', 'gap0');
add_block('simulink/Math Operations/Sum', [mdl '/Lag error'], 'Inputs', '+-');
add_block('simulink/Math Operations/Gain', [mdl '/Lag'], 'Gain', '1/0.5');
add_block('simulink/Math Operations/Sum', [mdl '/Closing speed'], 'Inputs', '+-');
add_block('simulink/Sources/Constant', [mdl '/Set speed'], 'Value', 'v_set');

wires = {'Clock/1', 'Lead speed/1'; 'Speed/1', 'Mode logic/1'; 'Gap/1', 'Mode logic/2'
    'Lead speed/1', 'Mode logic/3'; 'Set speed/1', 'Mode logic/4'; 'Previous mode/1', 'Mode logic/5'
    'Mode logic/2', 'Previous mode/1'; 'Mode logic/1', 'Lag error/1'; 'Acceleration/1', 'Lag error/2'
    'Lag error/1', 'Lag/1'; 'Lag/1', 'Acceleration/1'; 'Acceleration/1', 'Speed/1'
    'Lead speed/1', 'Closing speed/1'; 'Speed/1', 'Closing speed/2'; 'Closing speed/1', 'Gap/1'
    'Speed/1', 'v/1'; 'Gap/1', 'gap/1'; 'Mode logic/1', 'a_cmd/1'};
for k = 1:size(wires, 1)
    add_line(mdl, wires{k, 1}, wires{k, 2}, 'autorouting', 'on');
end
set_param(mdl, 'SolverType', 'Fixed-step', 'Solver', 'FixedStepDiscrete', 'FixedStep', '0.01', 'StopTime', '60');
Simulink.BlockDiagram.arrangeSystem(mdl);

save_system(mdl, fullfile(targetDir, [mdl '.slx']));
modelPath = fullfile(targetDir, [mdl '.slx']);
end

function code = modeLogic()
code = strjoin({
    'function [a_cmd, mode] = modeLogic(v, gap, v_lead, v_set, mode_prev)'
    'a_speed = 0.4 * (v_set - v);'
    'a_gap = 0.1 * (gap - (5 + 1.5 * v)) + 0.6 * (v_lead - v);'
    '% mode 1 = spacing, with a 0.2 m/s^2 hysteresis'
    'if mode_prev == 1'
    '    mode = double(a_gap <= a_speed + 0.2);'
    'else'
    '    mode = double(a_gap < a_speed);'
    'end'
    'if mode == 1'
    '    a_cmd = a_gap;'
    'else'
    '    a_cmd = a_speed;'
    'end'
    'a_cmd = min(max(a_cmd, -3), 2);'
    'end'}, newline);
end
