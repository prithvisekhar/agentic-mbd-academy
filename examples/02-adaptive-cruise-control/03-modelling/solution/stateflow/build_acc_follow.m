function modelPath = build_acc_follow(targetDir)
%BUILD_ACC_FOLLOW Build acc_follow.slx with the mode logic as a Stateflow chart.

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
closeModel = onCleanup(@() close_system(mdl, 0)); % also after an error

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
load_system('sflib');
add_block('sflib/Chart', [mdl '/Mode chart']);
chart = find(sfroot, '-isa', 'Stateflow.Chart', 'Path', [mdl '/Mode chart']);
chart.ActionLanguage = 'MATLAB';
chart.ChartUpdate = 'DISCRETE';
chart.SampleTime = '0.01';
for name = {'v', 'gap', 'v_lead', 'v_set'}
    chartData(chart, name{1}, 'Input');
end
for name = {'a_cmd'}
    chartData(chart, name{1}, 'Output');
end
speed = state(chart, [40 100 320 80], sprintf('Speed\nen, du: a_cmd = min(max(0.4*(v_set - v), -3), 2);'));
spacing = state(chart, [460 100 420 80], sprintf('Spacing\nen, du: a_cmd = min(max(0.1*(gap - (5 + 1.5*v)) + 0.6*(v_lead - v), -3), 2);'));
closer = '0.1*(gap - (5 + 1.5*v)) + 0.6*(v_lead - v)';
% The first mode is chosen on the default path, in the first step.
start = Stateflow.Junction(chart);
start.Position.Center = [400 40];
transition(chart, [], start, '');
transition(chart, start, spacing, ['[' closer ' < 0.4*(v_set - v)]']);
transition(chart, start, speed, '');
transition(chart, speed, spacing, ['[' closer ' < 0.4*(v_set - v)]']);
transition(chart, spacing, speed, ['[' closer ' > 0.4*(v_set - v) + 0.2]']); % 0.2 m/s^2 hysteresis

integrator = 'simulink/Discrete/Discrete-Time Integrator';
add_block(integrator, [mdl '/Acceleration'], 'SampleTime', '0.01', 'InitialCondition', '0');
add_block(integrator, [mdl '/Speed'], 'SampleTime', '0.01', 'InitialCondition', 'v0');
add_block(integrator, [mdl '/Gap'], 'SampleTime', '0.01', 'InitialCondition', 'gap0');
add_block('simulink/Math Operations/Sum', [mdl '/Lag error'], 'Inputs', '+-');
add_block('simulink/Math Operations/Gain', [mdl '/Lag'], 'Gain', '1/0.5');
add_block('simulink/Math Operations/Sum', [mdl '/Closing speed'], 'Inputs', '+-');
add_block('simulink/Sources/Constant', [mdl '/Set speed'], 'Value', 'v_set');

wires = {'Clock/1', 'Lead speed/1'; 'Speed/1', 'Mode chart/1'; 'Gap/1', 'Mode chart/2'
    'Lead speed/1', 'Mode chart/3'; 'Set speed/1', 'Mode chart/4'
    'Mode chart/1', 'Lag error/1'; 'Acceleration/1', 'Lag error/2'
    'Lag error/1', 'Lag/1'; 'Lag/1', 'Acceleration/1'; 'Acceleration/1', 'Speed/1'
    'Lead speed/1', 'Closing speed/1'; 'Speed/1', 'Closing speed/2'; 'Closing speed/1', 'Gap/1'
    'Speed/1', 'v/1'; 'Gap/1', 'gap/1'; 'Mode chart/1', 'a_cmd/1'};
for k = 1:size(wires, 1)
    add_line(mdl, wires{k, 1}, wires{k, 2}, 'autorouting', 'on');
end
set_param(mdl, 'SolverType', 'Fixed-step', 'Solver', 'FixedStepDiscrete', 'FixedStep', '0.01', 'StopTime', '60');
Simulink.BlockDiagram.arrangeSystem(mdl);

save_system(mdl, fullfile(targetDir, [mdl '.slx']));
modelPath = fullfile(targetDir, [mdl '.slx']);
end

function s = state(chart, position, label)
s = Stateflow.State(chart);
s.Position = position;
s.LabelString = label;
end

function transition(chart, from, to, label)
t = Stateflow.Transition(chart);
if ~isempty(from)
    t.Source = from;
end
t.Destination = to;
t.LabelString = label;
end

function chartData(chart, name, scope)
d = Stateflow.Data(chart);
d.Name = name;
d.Scope = scope;
d.Props.Array.Size = '1';
end
