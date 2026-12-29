function modelPath = build_btms_control(targetDir)
%BUILD_BTMS_CONTROL Build btms_control.slx with the modes as a Stateflow chart.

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
closeModel = onCleanup(@() close_system(mdl, 0)); % also after an error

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
% From t_fault the sensor reads 150 degC.
add_block('simulink/Sources/Constant', [mdl '/Failed value'], 'Value', '150', 'SampleTime', '1');
add_block('simulink/Logic and Bit Operations/Relational Operator', [mdl '/Sensor failed'], 'Operator', '>=');
add_block('simulink/Signal Routing/Switch', [mdl '/Reading'], 'Criteria', 'u2 ~= 0');
load_system('sflib');
add_block('sflib/Chart', [mdl '/Mode chart']);
chart = find(sfroot, '-isa', 'Stateflow.Chart', 'Path', [mdl '/Mode chart']);
chart.ActionLanguage = 'MATLAB';
chart.ChartUpdate = 'DISCRETE';
chart.SampleTime = '1';
for name = {'reading'}
    chartData(chart, name{1}, 'Input');
end
for name = {'mode'}
    chartData(chart, name{1}, 'Output');
end
off = state(chart, [300 100 160 60], sprintf('Off\nen, du: mode = 0;'));
cooling = state(chart, [40 260 160 60], sprintf('Cooling\nen, du: mode = 1;'));
heating = state(chart, [560 260 160 60], sprintf('Heating\nen, du: mode = 2;'));
fault = state(chart, [300 420 160 60], sprintf('Fault\nen, du: mode = 3;'));
failed = '[reading < -40 || reading > 90]';
% The first mode is chosen on the default path, in the first step.
start = Stateflow.Junction(chart);
start.Position.Center = [380 40];
transition(chart, [], start, '');
transition(chart, start, fault, failed);
transition(chart, start, cooling, '[reading > 35]');
transition(chart, start, heating, '[reading < 10]');
transition(chart, start, off, '');
% Fault is created first from each state, so it is checked first. Nothing leaves it.
for from = [off cooling heating]
    transition(chart, from, fault, failed);
end
transition(chart, off, cooling, '[reading > 35]');
transition(chart, off, heating, '[reading < 10]');
transition(chart, cooling, off, '[reading < 30]');
transition(chart, heating, off, '[reading > 15]');

add_block('simulink/User-Defined Functions/MATLAB Function', [mdl '/Heat flow']);
chart = find(sfroot, '-isa', 'Stateflow.EMChart', 'Path', [mdl '/Heat flow']);
chart.Script = heatFlow();
add_block('simulink/Discrete/Discrete-Time Integrator', [mdl '/Temperature'], ...
    'SampleTime', '1', 'InitialCondition', 'T0');

wires = {'Temperature/1', 'Reading/3'; 'Clock/1', 'Sensor failed/1'; 't_fault/1', 'Sensor failed/2'
    'Sensor failed/1', 'Reading/2'; 'Failed value/1', 'Reading/1'; 'Reading/1', 'Mode chart/1'
    'Mode chart/1', 'Heat flow/1'; 'Temperature/1', 'Heat flow/2'; 'T_amb/1', 'Heat flow/3'
    'q_load/1', 'Heat flow/4'; 'Heat flow/1', 'Temperature/1'; 'Temperature/1', 'T/1'; 'Mode chart/1', 'mode/1'};
for k = 1:size(wires, 1)
    add_line(mdl, wires{k, 1}, wires{k, 2}, 'autorouting', 'on');
end
set_param(mdl, 'SolverType', 'Fixed-step', 'Solver', 'FixedStepDiscrete', 'FixedStep', '1', 'StopTime', '7200');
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

function code = heatFlow()
code = strjoin({
    'function dT = heatFlow(mode, T, T_amb, q_load)'
    'q = 200 * (mode == 2) - 300 * (mode == 1) + q_load - 5 * (T - T_amb);'
    'dT = q / 5000;'
    'end'}, newline);
end
