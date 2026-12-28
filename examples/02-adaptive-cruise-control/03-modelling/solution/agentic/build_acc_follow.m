function modelPath = build_acc_follow(targetDir)
%BUILD_ACC_FOLLOW Build and save acc_follow.slx.
mdl = 'acc_follow';
if bdIsLoaded(mdl)
    % Human correction: the agent's version discarded unsaved work here.
    if strcmp(get_param(mdl, 'Dirty'), 'on')
        error('solution:unsavedModel', 'Save or close %s first: it has unsaved changes.', mdl);
    end
    close_system(mdl, 0);
end
new_system(mdl);
% Ts is written literally so that tests only see the five scenario variables.
set_param(mdl, 'SolverType', 'Fixed-step', 'Solver', 'ode4', ...
    'FixedStep', '0.01', 'StopTime', '60');

mw = get_param(mdl, 'ModelWorkspace');
assignin(mw, 'v0', 20);
assignin(mw, 'v_set', 30);
assignin(mw, 'gap0', 200);
assignin(mw, 't_lead', [0; 60]);
assignin(mw, 'v_lead', [35; 35]);

add = @(lib, name, varargin) add_block(lib, [mdl '/' name], varargin{:});
add('simulink/Sources/Clock', 'Clock');
add('simulink/Lookup Tables/1-D Lookup Table', 'LeadSpeed', ...
    'BreakpointsForDimension1', 't_lead', 'Table', 'v_lead', ...
    'InterpMethod', 'Linear point-slope', 'ExtrapMethod', 'Clip');
add('simulink/Sources/Constant', 'SetSpeed', 'Value', 'v_set');
add('simulink/User-Defined Functions/MATLAB Function', 'Controller');
add('simulink/Discrete/Unit Delay', 'ModeMemory', ...
    'InitialCondition', '0', 'SampleTime', '0.01');
add('simulink/Math Operations/Sum', 'LagError', 'Inputs', '+-');
add('simulink/Math Operations/Gain', 'LagGain', 'Gain', '1/0.5');
add('simulink/Continuous/Integrator', 'Accel', 'InitialCondition', '0');
add('simulink/Continuous/Integrator', 'Speed', 'InitialCondition', 'v0');
add('simulink/Math Operations/Sum', 'RelSpeed', 'Inputs', '+-');
add('simulink/Continuous/Integrator', 'Gap', 'InitialCondition', 'gap0');
add('simulink/Sinks/Out1', 'v');
add('simulink/Sinks/Out1', 'gap');
add('simulink/Sinks/Out1', 'a_cmd');

cfg = get_param([mdl '/Controller'], 'MATLABFunctionConfiguration');
cfg.FunctionScript = strjoin({
    'function [a_cmd, spacing] = controller(v, gap, v_lead, v_set, spacing_prev)'
    '%#codegen'
    'a_speed = 0.4*(v_set - v);'
    'a_space = 0.1*(gap - (5 + 1.5*v)) + 0.6*(v_lead - v);'
    'if spacing_prev > 0.5'
    '    spacing = double(a_space <= a_speed + 0.2);'
    'else'
    '    spacing = double(a_space < a_speed);'
    'end'
    'if spacing > 0.5'
    '    a = a_space;'
    'else'
    '    a = a_speed;'
    'end'
    'a_cmd = min(max(a, -3), 2);'
    'end'}, newline);

wire = @(src, dst) add_line(mdl, src, dst, 'autorouting', 'on');
wire('Clock/1', 'LeadSpeed/1');
wire('Speed/1', 'Controller/1');
wire('Gap/1', 'Controller/2');
wire('LeadSpeed/1', 'Controller/3');
wire('SetSpeed/1', 'Controller/4');
wire('ModeMemory/1', 'Controller/5');
wire('Controller/2', 'ModeMemory/1');
wire('Controller/1', 'LagError/1');
wire('Accel/1', 'LagError/2');
wire('LagError/1', 'LagGain/1');
wire('LagGain/1', 'Accel/1');
wire('Accel/1', 'Speed/1');
wire('LeadSpeed/1', 'RelSpeed/1');
wire('Speed/1', 'RelSpeed/2');
wire('RelSpeed/1', 'Gap/1');
wire('Speed/1', 'v/1');
wire('Gap/1', 'gap/1');
wire('Controller/1', 'a_cmd/1');

Simulink.BlockDiagram.arrangeSystem(mdl);
modelPath = char(fullfile(targetDir, [mdl '.slx']));
save_system(mdl, modelPath);
close_system(mdl);
end
