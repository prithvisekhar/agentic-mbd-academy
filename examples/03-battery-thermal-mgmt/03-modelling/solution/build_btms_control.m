function modelPath = build_btms_control(targetDir)
%BUILD_BTMS_CONTROL Build btms_control.slx.

if nargin < 1 || isempty(targetDir)
    targetDir = pwd;
end

mdl = 'btms_control';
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
mws.assignin('T0', 25);
mws.assignin('T_amb', 25);
mws.assignin('q_load', 100);
mws.assignin('t_fault', Inf);

% Interface: temperature first, then mode (0 Off, 1 Cooling, 2 Heating, 3 Fault).
add_block('simulink/Sinks/Out1', [mdl '/T'], 'Position', [520, 48, 550, 62]);
add_block('simulink/Sinks/Out1', [mdl '/mode'], 'Position', [520, 128, 550, 142]);

add_block('simulink/Sources/Digital Clock', [mdl '/Clock'], 'SampleTime', '1');
for name = {'T_amb', 'q_load', 't_fault'}
    add_block('simulink/Sources/Constant', [mdl '/' name{1}], 'Value', name{1}, 'SampleTime', '1');
end
add_block('simulink/User-Defined Functions/MATLAB Function', [mdl '/Modes']);
chart = find(sfroot, '-isa', 'Stateflow.EMChart', 'Path', [mdl '/Modes']);
chart.Script = modes();
add_block('simulink/User-Defined Functions/MATLAB Function', [mdl '/Heat flow']);
chart = find(sfroot, '-isa', 'Stateflow.EMChart', 'Path', [mdl '/Heat flow']);
chart.Script = heatFlow();
add_block('simulink/Discrete/Unit Delay', [mdl '/Previous mode'], 'SampleTime', '1', 'InitialCondition', '0');
add_block('simulink/Discrete/Discrete-Time Integrator', [mdl '/Temperature'], ...
    'SampleTime', '1', 'InitialCondition', 'T0');

wires = {'Temperature/1', 'Modes/1'; 'Clock/1', 'Modes/2'; 't_fault/1', 'Modes/3'
    'Previous mode/1', 'Modes/4'; 'Modes/1', 'Previous mode/1'; 'Modes/1', 'Heat flow/1'
    'Temperature/1', 'Heat flow/2'; 'T_amb/1', 'Heat flow/3'; 'q_load/1', 'Heat flow/4'
    'Heat flow/1', 'Temperature/1'; 'Temperature/1', 'T/1'; 'Modes/1', 'mode/1'};
for k = 1:size(wires, 1)
    add_line(mdl, wires{k, 1}, wires{k, 2}, 'autorouting', 'on');
end
set_param(mdl, 'SolverType', 'Fixed-step', 'Solver', 'FixedStepDiscrete', 'FixedStep', '1', 'StopTime', '7200');
Simulink.BlockDiagram.arrangeSystem(mdl);

save_system(mdl, fullfile(targetDir, [mdl '.slx']));
modelPath = fullfile(targetDir, [mdl '.slx']);
end

function code = modes()
code = strjoin({
    'function mode = modes(T, t, t_fault, mode_prev)'
    'reading = T;'
    'if t >= t_fault'
    '    reading = 150;'
    'end'
    'mode = mode_prev;'
    'if mode_prev == 3 || reading < -40 || reading > 90'
    '    mode = 3;'
    'elseif mode_prev == 1 && reading < 30 || mode_prev == 2 && reading > 15'
    '    mode = 0;'
    'elseif mode_prev == 0 && reading > 35'
    '    mode = 1;'
    'elseif mode_prev == 0 && reading < 10'
    '    mode = 2;'
    'end'
    'end'}, newline);
end

function code = heatFlow()
code = strjoin({
    'function dT = heatFlow(mode, T, T_amb, q_load)'
    'q = 200 * (mode == 2) - 300 * (mode == 1) + q_load - 5 * (T - T_amb);'
    'dT = q / 5000;'
    'end'}, newline);
end
