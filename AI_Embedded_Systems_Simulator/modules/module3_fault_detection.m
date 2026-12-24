
%% MODULE 3: MULTI-SENSOR FAULT DETECTION

clc;
clear;

%% 1. SIMULATION SETTINGS

simulation_time = 100;
time = 1:simulation_time;

%% 2. GENERATE SENSOR TELEMETRY

temperature = 30 + 2*randn(1, simulation_time);
voltage = 12 + 0.2*randn(1, simulation_time);
current = 1.5 + 0.1*randn(1, simulation_time);

%% 3. FAULT INJECTION FOR TESTING

inject_fault = true;

if inject_fault
    temperature(20) = 45;
    voltage(40) = 14;
    current(60) = 2.5;
end

%% 4. DEFINE SAFETY LIMITS

temperature_limit = 40;
voltage_min = 11;
voltage_max = 13;
current_limit = 2;

%% 5. INITIALIZE SYSTEM

system_state = "ACTIVE";
fault_log = {};

fprintf('\n====================================\n');
fprintf(' MULTI-SENSOR FAULT DETECTION\n');
fprintf('====================================\n');

%% 6. MONITOR SENSOR READINGS

for i = 1:simulation_time

    fprintf('\nReading %d\n', i);

    fprintf('Temperature: %.2f C\n', temperature(i));
    fprintf('Voltage: %.2f V\n', voltage(i));
    fprintf('Current: %.2f A\n', current(i));

    % Check every sensor independently

    reading_has_fault = false;

    if temperature(i) > temperature_limit

        fault_log{end+1} = sprintf( ...
            'Reading %d | High Temperature | %.2f C', ...
            i, temperature(i));

        fprintf('FAULT: High Temperature!\n');
        reading_has_fault = true;

    end

    if voltage(i) < voltage_min || voltage(i) > voltage_max

        fault_log{end+1} = sprintf( ...
            'Reading %d | Abnormal Voltage | %.2f V', ...
            i, voltage(i));

        fprintf('FAULT: Abnormal Voltage!\n');
        reading_has_fault = true;

    end

    if current(i) > current_limit

        fault_log{end+1} = sprintf( ...
            'Reading %d | High Current | %.2f A', ...
            i, current(i));

        fprintf('FAULT: High Current!\n');
        reading_has_fault = true;

    end

    % Transition to SAFE if any fault is detected

    if reading_has_fault
        system_state = "SAFE";
        fprintf('System State: SAFE\n');
    else
        fprintf('System State: ACTIVE\n');
    end

end

%% 7. DISPLAY FAULT HISTORY

fprintf('\n====================================\n');
fprintf(' FAULT HISTORY\n');
fprintf('====================================\n');

if isempty(fault_log)

    disp('No faults detected.');

else

    for j = 1:length(fault_log)
        fprintf('%s\n', fault_log{j});
    end

end

%% 8. SAVE FAULT HISTORY TO CSV

if ~isempty(fault_log)

    fault_table = table( ...
        string(fault_log(:)), ...
        'VariableNames', {'FaultDetails'});

    writetable(fault_table, 'module3_fault_log.csv');

    disp('Fault history saved to module3_fault_log.csv');

end

%% 9. FINAL SYSTEM REPORT

fprintf('\n====================================\n');
fprintf(' FINAL SYSTEM REPORT\n');
fprintf('====================================\n');

fprintf('System State: %s\n', system_state);
fprintf('Total Faults Detected: %d\n', length(fault_log));

%% 10. TELEMETRY VISUALIZATION

figure;

subplot(3,1,1);
plot(time, temperature);
yline(temperature_limit, '--r', 'Temperature Limit');
title('Temperature Monitoring');
ylabel('Temperature (C)');
grid on;

subplot(3,1,2);
plot(time, voltage);
yline(voltage_min, '--r', 'Minimum Voltage');
yline(voltage_max, '--r', 'Maximum Voltage');
title('Voltage Monitoring');
ylabel('Voltage (V)');
grid on;

subplot(3,1,3);
plot(time, current);
yline(current_limit, '--r', 'Current Limit');
title('Current Monitoring');
ylabel('Current (A)');
xlabel('Time');
grid on;

sgtitle('Multi-Sensor Embedded System Monitoring');
