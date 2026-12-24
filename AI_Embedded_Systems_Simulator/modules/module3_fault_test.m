
%% MODULE 3: AUTOMATIC FAULT DETECTION

clc;
clear;
close all;

%% 1. Simulate sensor readings

%temperature = 30 + 2*randn(1,100);
temperature = 30 + 2*randn(1,100);
temperature(10) = 45;
voltage = 12 + 0.2*randn(1,100);
current = 1.5 + 0.1*randn(1,100);

%% 2. Define operating limits

temperature_limit = 40;
voltage_min = 11;
voltage_max = 13;
current_limit = 2;

%% 3. Check sensor readings

system_state = "ACTIVE";

for i = 1:100

    fprintf('\nChecking sensor reading %d\n',i);

    fprintf('Temperature: %.2f C\n',temperature(i));
    fprintf('Voltage: %.2f V\n',voltage(i));
    fprintf('Current: %.2f A\n',current(i));

    % Temperature fault
    if temperature(i) > temperature_limit

        disp('FAULT: High temperature detected.');
        system_state = "SAFE";

        % Voltage fault
    elseif voltage(i) < voltage_min || voltage(i) > voltage_max

        disp('FAULT: Abnormal voltage detected.');
        system_state = "SAFE";

        % Current fault
    elseif current(i) > current_limit

        disp('FAULT: High current detected.');
        system_state = "SAFE";

    end

    fprintf('System State: %s\n',system_state);

    if system_state == "SAFE"
        disp('Protective mode activated.');
        break;
    end

end

if system_state == "ACTIVE"
    disp('All sensor readings are within normal limits.');
end
