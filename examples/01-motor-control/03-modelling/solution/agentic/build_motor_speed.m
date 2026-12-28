function modelPath = build_motor_speed(targetDir)
%BUILD_MOTOR_SPEED Build and save motor_speed.slx in targetDir.
mdl = 'motor_speed';
if bdIsLoaded(mdl)
    % Human correction: the agent's version discarded unsaved work here.
    if strcmp(get_param(mdl, 'Dirty'), 'on')
        error('solution:unsavedModel', 'Save or close %s first: it has unsaved changes.', mdl);
    end
    close_system(mdl, 0);
end
new_system(mdl);
closeModel = onCleanup(@() close_system(mdl, 0));

params = struct('J', 0.01, 'b', 0.1, 'Ke', 0.01, 'Kt', 0.01, 'R', 1, 'L', 0.5, ...
    'Kp', 100, 'Ki', 200, 'Kd', 10, 'N', 100, 'V_max', 12, 'omega_ref', 1);
mws = get_param(mdl, 'ModelWorkspace');
names = fieldnames(params);
for k = 1:numel(names)
    assignin(mws, names{k}, params.(names{k}));
end

add_block('simulink/Sources/Step', [mdl '/Reference'], ...
    'Time', '0', 'Before', '0', 'After', 'omega_ref');
add_block('simulink/Math Operations/Sum', [mdl '/Error'], 'Inputs', '+-');
add_block('simulink/Continuous/PID Controller', [mdl '/PID']);
set_param([mdl '/PID'], 'Controller', 'PID', 'Form', 'Parallel', ...
    'P', 'Kp', 'I', 'Ki', 'D', 'Kd', 'N', 'N', ...
    'LimitOutput', 'on', ...
    'UpperSaturationLimit', 'V_max', 'LowerSaturationLimit', '-V_max', ...
    'AntiWindupMode', 'clamping');

plant = [mdl '/DC Motor Plant'];
add_block('built-in/Subsystem', plant);
buildPlant(plant);

add_block('simulink/Sinks/Out1', [mdl '/omega']);
add_block('simulink/Sinks/Out1', [mdl '/V_cmd']);

add_line(mdl, 'Reference/1', 'Error/1');
add_line(mdl, 'Error/1', 'PID/1');
h = add_line(mdl, 'PID/1', 'DC Motor Plant/1');
set_param(h, 'Name', 'V_cmd');
add_line(mdl, 'PID/1', 'V_cmd/1', 'autorouting', 'on');
h = add_line(mdl, 'DC Motor Plant/1', 'omega/1');
set_param(h, 'Name', 'omega');
add_line(mdl, 'DC Motor Plant/1', 'Error/2', 'autorouting', 'on');

% Small MaxStep and adaptive zero crossing: clamping can switch rapidly at the limit.
set_param(mdl, 'StopTime', '3', 'Solver', 'ode45', ...
    'MaxStep', '1e-3', 'RelTol', '1e-6', 'ZeroCrossAlgorithm', 'Adaptive');
Simulink.BlockDiagram.arrangeSystem(plant);
Simulink.BlockDiagram.arrangeSystem(mdl);

modelPath = fullfile(targetDir, [mdl '.slx']);
save_system(mdl, modelPath);
end

function buildPlant(sys)
% L di/dt = V - R*i - Ke*omega;  J domega/dt = Kt*i - b*omega
add_block('simulink/Sources/In1', [sys '/V']);
add_block('simulink/Math Operations/Sum', [sys '/SumV'], 'Inputs', '+--');
add_block('simulink/Math Operations/Gain', [sys '/InvL'], 'Gain', '1/L');
add_block('simulink/Continuous/Integrator', [sys '/Current']);
add_block('simulink/Math Operations/Gain', [sys '/Resistance'], 'Gain', 'R');
add_block('simulink/Math Operations/Gain', [sys '/BackEMF'], 'Gain', 'Ke');
add_block('simulink/Math Operations/Gain', [sys '/TorqueConst'], 'Gain', 'Kt');
add_block('simulink/Math Operations/Sum', [sys '/SumT'], 'Inputs', '+-');
add_block('simulink/Math Operations/Gain', [sys '/InvJ'], 'Gain', '1/J');
add_block('simulink/Continuous/Integrator', [sys '/Speed']);
add_block('simulink/Math Operations/Gain', [sys '/Friction'], 'Gain', 'b');
add_block('simulink/Sinks/Out1', [sys '/omega']);

lines = {
    'V/1',           'SumV/1'
    'SumV/1',        'InvL/1'
    'InvL/1',        'Current/1'
    'Current/1',     'Resistance/1'
    'Resistance/1',  'SumV/2'
    'BackEMF/1',     'SumV/3'
    'Current/1',     'TorqueConst/1'
    'TorqueConst/1', 'SumT/1'
    'SumT/1',        'InvJ/1'
    'InvJ/1',        'Speed/1'
    'Speed/1',       'omega/1'
    'Speed/1',       'Friction/1'
    'Friction/1',    'SumT/2'
    'Speed/1',       'BackEMF/1'
    };
for k = 1:size(lines, 1)
    add_line(sys, lines{k, 1}, lines{k, 2}, 'autorouting', 'on');
end
end
