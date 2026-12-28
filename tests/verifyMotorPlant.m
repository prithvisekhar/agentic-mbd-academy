function verifyMotorPlant(tc, t, omega, V_cmd)
%VERIFYMOTORPLANT The reported V_cmd, fed into the motor, must give the reported speed.
%   Catches a limit applied to the reported command but not to the motor itself.

J = 0.01; b = 0.1; Ke = 0.01; Kt = 0.01; R = 1; L = 0.5;
plant = ss([-b/J, Kt/J; -Ke/L, -R/L], [0; 1/L], [1, 0], 0);

[t, k] = unique(t);
grid = linspace(t(1), t(end), 30001).';
expected = lsim(plant, interp1(t, V_cmd(k), grid), grid);

tc.verifyEqual(interp1(t, omega(k), grid), expected, 'AbsTol', 0.01, ...
    'REQ-005 failed: the motor did not receive the reported V_cmd.');
end
