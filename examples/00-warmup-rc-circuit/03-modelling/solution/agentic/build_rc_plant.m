function modelPath = build_rc_plant(targetDir)
%BUILD_RC_PLANT Build and save rc_plant.slx in targetDir.
mdl = 'rc_plant';
if bdIsLoaded(mdl)
    % Human correction: the agent's version discarded unsaved work here.
    if strcmp(get_param(mdl, 'Dirty'), 'on')
        error('solution:unsavedModel', 'Save or close %s first: it has unsaved changes.', mdl);
    end
    close_system(mdl, 0);
end
new_system(mdl);
closeModel = onCleanup(@() close_system(mdl, 0));

mws = get_param(mdl, 'ModelWorkspace');
assignin(mws, 'R', 10e3);
assignin(mws, 'C', 100e-6);
assignin(mws, 'V_in', 5);

add_block('simulink/Sources/Step', [mdl '/Input'], ...
    'Time', '0', 'Before', '0', 'After', 'V_in');
add_block('simulink/Math Operations/Sum', [mdl '/Diff'], 'Inputs', '+-');
add_block('simulink/Math Operations/Gain', [mdl '/InvRC'], 'Gain', '1/(R*C)');
add_block('simulink/Continuous/Integrator', [mdl '/Capacitor'], ...
    'InitialCondition', '0');
add_block('simulink/Sinks/Out1', [mdl '/V_c']);

add_line(mdl, 'Input/1', 'Diff/1');
add_line(mdl, 'Diff/1', 'InvRC/1');
add_line(mdl, 'InvRC/1', 'Capacitor/1');
h = add_line(mdl, 'Capacitor/1', 'V_c/1');
set_param(h, 'Name', 'V_c');
add_line(mdl, 'Capacitor/1', 'Diff/2', 'autorouting', 'on');

set_param(mdl, 'StopTime', '5', 'Solver', 'ode45', ...
    'MaxStep', '0.01', 'RelTol', '1e-6');
Simulink.BlockDiagram.arrangeSystem(mdl);

modelPath = fullfile(targetDir, [mdl '.slx']);
save_system(mdl, modelPath);
end
