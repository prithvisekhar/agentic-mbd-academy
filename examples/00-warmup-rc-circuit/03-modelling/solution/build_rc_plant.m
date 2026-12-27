function modelPath = build_rc_plant(targetDir, R, C, V_in)
%BUILD_RC_PLANT Programmatically build the first-order RC circuit Simulink model.
%   modelPath = build_rc_plant(targetDir, R, C, V_in) creates rc_plant.slx in
%   targetDir (default: current folder) with parameters R (10e3 ohm),
%   C (100e-6 F), and V_in (5 V).

if nargin < 1 || isempty(targetDir)
    targetDir = pwd;
end
if nargin < 2 || isempty(R)
    R = 10e3;
end
if nargin < 3 || isempty(C)
    C = 100e-6;
end
if nargin < 4 || isempty(V_in)
    V_in = 5;
end

modelName = 'rc_plant';
if bdIsLoaded(modelName)
    if strcmp(get_param(modelName, 'Dirty'), 'on')
        error('solution:unsavedModel', 'Save or close %s first: it has unsaved changes.', modelName);
    end
    close_system(modelName, 0);
end

new_system(modelName);

% Filled before any block is added, so block parameters never resolve from the base workspace.
mdlWks = get_param(modelName, 'ModelWorkspace');
mdlWks.assignin('R', R);
mdlWks.assignin('C', C);
mdlWks.assignin('V_in', V_in);

add_block('simulink/Sources/Step', [modelName '/Step'], ...
    'Time', '0', 'Before', '0', 'After', 'V_in', ...
    'Position', [60, 80, 90, 110]);
add_block('simulink/Math Operations/Subtract', [modelName '/Subtract'], ...
    'Position', [150, 85, 180, 125]);
add_block('simulink/Math Operations/Gain', [modelName '/Gain'], ...
    'Gain', '1/(R*C)', ...
    'Position', [230, 90, 290, 120]);
add_block('simulink/Continuous/Integrator', [modelName '/Integrator'], ...
    'InitialCondition', '0', ...
    'Position', [340, 90, 370, 120]);
add_block('simulink/Sinks/Out1', [modelName '/V_c'], ...
    'Position', [440, 98, 470, 112]);

add_line(modelName, 'Step/1', 'Subtract/1');
add_line(modelName, 'Subtract/1', 'Gain/1');
add_line(modelName, 'Gain/1', 'Integrator/1');
add_line(modelName, 'Integrator/1', 'V_c/1');
add_line(modelName, 'Integrator/1', 'Subtract/2', 'autorouting', 'on');

set_param(modelName, ...
    'SolverType', 'Variable-step', ...
    'Solver', 'ode45', ...
    'MaxStep', '0.01', ...
    'StopTime', '5', ...
    'SaveTime', 'on', ...
    'TimeSaveName', 'tout', ...
    'SaveOutput', 'on', ...
    'OutputSaveName', 'yout', ...
    'SaveFormat', 'Array', ...
    'ReturnWorkspaceOutputs', 'on');

if ~isfolder(targetDir)
    mkdir(targetDir);
end
modelPath = fullfile(targetDir, [modelName '.slx']);
save_system(modelName, modelPath);
end
