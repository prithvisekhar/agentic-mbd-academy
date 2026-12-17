classdef ProjectStructureTest < matlab.unittest.TestCase
    % Sanity test: every example has the common phase structure.
    properties (TestParameter)
        example = {'00-warmup-rc-circuit','01-motor-control', ...
                   '02-adaptive-cruise-control','03-battery-thermal-mgmt'};
    end
    methods (Test)
        function hasPhaseFolders(tc, example)
            root = fullfile(fileparts(mfilename('fullpath')), '..', 'examples', example);
            phases = {'00-overview','01-requirements','02-architecture','03-modelling', ...
                      '04-mil','05-codegen','06-sil','07-static-analysis','08-hil','09-evidence-pack'};
            for k = 1:numel(phases)
                tc.verifyTrue(isfolder(fullfile(root, phases{k})), ...
                    sprintf('%s is missing %s', example, phases{k}));
            end
        end
    end
end
