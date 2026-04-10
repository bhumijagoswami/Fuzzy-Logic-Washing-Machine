% Washing Machine Fuzzy Logic Controller
% Author: [Your Name]
% Description: Automates wash cycle time based on Dirt Level and Load Size.
% =========================================================================

% 1. Initialize the Mamdani Fuzzy Inference System
washingFIS = mamfis('Name', 'WashingMachineController');

% 2. Add Input 1: Dirt Level (Scale 0 to 100)
washingFIS = addInput(washingFIS, [0 100], 'Name', 'DirtLevel');
washingFIS = addMF(washingFIS, 'DirtLevel', 'trimf', [-50 0 50], 'Name', 'Low');
washingFIS = addMF(washingFIS, 'DirtLevel', 'trimf', [0 50 100], 'Name', 'Medium');
washingFIS = addMF(washingFIS, 'DirtLevel', 'trimf', [50 100 150], 'Name', 'High');

% 3. Add Input 2: Load Size (Scale 0 to 100)
washingFIS = addInput(washingFIS, [0 100], 'Name', 'LoadSize');
washingFIS = addMF(washingFIS, 'LoadSize', 'trimf', [-50 0 50], 'Name', 'Small');
washingFIS = addMF(washingFIS, 'LoadSize', 'trimf', [0 50 100], 'Name', 'Medium');
washingFIS = addMF(washingFIS, 'LoadSize', 'trimf', [50 100 150], 'Name', 'Large');

% 4. Add Output: Cycle Time (Scale 0 to 120 minutes)
washingFIS = addOutput(washingFIS, [0 120], 'Name', 'CycleTime');
washingFIS = addMF(washingFIS, 'CycleTime', 'trimf', [-60 0 60], 'Name', 'Short');
washingFIS = addMF(washingFIS, 'CycleTime', 'trimf', [0 60 120], 'Name', 'Medium');
washingFIS = addMF(washingFIS, 'CycleTime', 'trimf', [60 120 180], 'Name', 'Long');

% 5. Define Fuzzy Rules
% Matrix format: [Input1 Input2 Output Weight Operator(1=AND)]
ruleList = [
    1 1 1 1 1; % If Dirt=Low(1) & Load=Small(1) -> Time=Short(1)
    1 2 1 1 1; % If Dirt=Low(1) & Load=Medium(2) -> Time=Short(1)
    1 3 2 1 1; % If Dirt=Low(1) & Load=Large(3) -> Time=Medium(2)
    2 1 1 1 1; % If Dirt=Medium(2) & Load=Small(1) -> Time=Short(1)
    2 2 2 1 1; % If Dirt=Medium(2) & Load=Medium(2) -> Time=Medium(2)
    2 3 3 1 1; % If Dirt=Medium(2) & Load=Large(3) -> Time=Long(3)
    3 1 2 1 1; % If Dirt=High(3) & Load=Small(1) -> Time=Medium(2)
    3 2 3 1 1; % If Dirt=High(3) & Load=Medium(2) -> Time=Long(3)
    3 3 3 1 1  % If Dirt=High(3) & Load=Large(3) -> Time=Long(3)
];

% Add the rules to the FIS
washingFIS = addRule(washingFIS, ruleList);

% =========================================================================
% 6. Visualization and GUI
% =========================================================================

% Plot Membership Functions
figure('Name', 'Membership Functions', 'NumberTitle', 'off');

subplot(3,1,1); 
plotmf(washingFIS, 'input', 1); 
title('Input 1: Dirt Level');

subplot(3,1,2); 
plotmf(washingFIS, 'input', 2); 
title('Input 2: Load Size');

subplot(3,1,3); 
plotmf(washingFIS, 'output', 1); 
title('Output: Cycle Time (Minutes)');

% Open the interactive Rule Viewer GUI
ruleview(washingFIS);