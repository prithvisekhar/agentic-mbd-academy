function modelPath = build_btms_control(targetDir)
%BUILD_BTMS_CONTROL Build and save btms_control.slx.
mdl = 'btms_control';
if bdIsLoaded(mdl)
    % Human correction: the agent's version discarded unsaved work here.
    if strcmp(get_param(mdl, 'Dirty'), 'on')
        error('solution:unsavedModel', 'Save or close %s first: it has unsaved changes.', mdl);
    end
    close_system(mdl, 0);
end
new_system(mdl);
set_param(mdl, 'SolverType', 'Fixed-step', 'Solver', 'FixedStepDiscrete', ...
    'FixedStep', '1', 'StopTime', '3600');

mw = get_param(mdl, 'ModelWorkspace');
assignin(mw, 'T0', 25);
assignin(mw, 'T_amb', 25);
assignin(mw, 'q_load', 100);
assignin(mw, 't_fault', Inf);

add = @(lib, name, varargin) add_block(lib, [mdl '/' name], varargin{:});
add('simulink/Sources/Digital Clock', 'Clock', 'SampleTime', '1');
add('simulink/Sources/Constant', 'FaultTime', 'Value', 't_fault', 'SampleTime', '1');
add('simulink/Sources/Constant', 'Ambient', 'Value', 'T_amb', 'SampleTime', '1');
add('simulink/Sources/Constant', 'Load', 'Value', 'q_load', 'SampleTime', '1');
add('simulink/User-Defined Functions/MATLAB Function', 'Controller');
add('simulink/Discrete/Unit Delay', 'ModeMemory', ...
    'InitialCondition', '0', 'SampleTime', '1');
add('simulink/Discrete/Unit Delay', 'HoldMemory', ...
    'InitialCondition', '60', 'SampleTime', '1');
add('simulink/Math Operations/Sum', 'Loss', 'Inputs', '+-');
add('simulink/Math Operations/Gain', 'LossGain', 'Gain', '5');
add('simulink/Math Operations/Sum', 'HeatSum', 'Inputs', '++-');
add('simulink/Discrete/Discrete-Time Integrator', 'Temperature', ...
    'IntegratorMethod', 'Integration: Forward Euler', ...
    'gainval', '1/5000', 'InitialCondition', 'T0', 'SampleTime', '1');
add('simulink/Sinks/Out1', 'T');
add('simulink/Sinks/Out1', 'mode');

cfg = get_param([mdl '/Controller'], 'MATLABFunctionConfiguration');
cfg.FunctionScript = strjoin({
    'function [mode, hold, q_act] = controller(T, t, t_fault, mode_prev, hold_prev)'
    '%#codegen'
    '% Modes: 0 Off, 1 Cooling, 2 Heating, 3 Fault (latched).'
    'reading = T;'
    'if t >= t_fault'
    '    reading = 150;'
    'end'
    'mode = mode_prev;'
    'if mode_prev == 3 || reading < -40 || reading > 90'
    '    mode = 3;'
    'elseif hold_prev >= 60'
    '    % Minimum 60 s between normal mode changes; a fault is not delayed.'
    '    if mode_prev == 0 && reading > 35'
    '        mode = 1;'
    '    elseif mode_prev == 0 && reading < 10'
    '        mode = 2;'
    '    elseif mode_prev == 1 && reading < 30'
    '        mode = 0;'
    '    elseif mode_prev == 2 && reading > 15'
    '        mode = 0;'
    '    end'
    'end'
    'if mode ~= mode_prev'
    '    hold = 1;'
    'else'
    '    hold = min(hold_prev + 1, 60);'
    'end'
    'q_act = 200*double(mode == 2) - 300*double(mode == 1);'
    'end'}, newline);

wire = @(src, dst) add_line(mdl, src, dst, 'autorouting', 'on');
wire('Temperature/1', 'Controller/1');
wire('Clock/1', 'Controller/2');
wire('FaultTime/1', 'Controller/3');
wire('ModeMemory/1', 'Controller/4');
wire('HoldMemory/1', 'Controller/5');
wire('Controller/1', 'ModeMemory/1');
wire('Controller/2', 'HoldMemory/1');
wire('Temperature/1', 'Loss/1');
wire('Ambient/1', 'Loss/2');
wire('Loss/1', 'LossGain/1');
wire('Controller/3', 'HeatSum/1');
wire('Load/1', 'HeatSum/2');
wire('LossGain/1', 'HeatSum/3');
wire('HeatSum/1', 'Temperature/1');
wire('Temperature/1', 'T/1');
wire('Controller/1', 'mode/1');

Simulink.BlockDiagram.arrangeSystem(mdl);
modelPath = char(fullfile(targetDir, [mdl '.slx']));
save_system(mdl, modelPath);
close_system(mdl);
end
