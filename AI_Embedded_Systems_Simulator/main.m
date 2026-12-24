
%% AI-INTEGRATED EMBEDDED SYSTEM SIMULATOR
% Main Controller

clc;
clear;
close all;

%% MODULE 1: SENSOR SIMULATION

simulation_time = 100;
time = 1:simulation_time;

temperature = 30 + 2*randn(1, simulation_time);
voltage = 12 + 0.2*randn(1, simulation_time);
current = 1.5 + 0.1*randn(1, simulation_time);

%% MODULE 2: FAULT INJECTION

inject_fault = true;

if inject_fault
    temperature(20) = 45;
    voltage(40) = 14;
    current(60) = 2.5;
end

%% MODULE 3: SAFETY LIMITS

temperature_limit = 40;
voltage_min = 11;
voltage_max = 13;
current_limit = 2;

%% MODULE 4: INITIALIZE SYSTEM

system_state = "IDLE";
fault_log = {};

fprintf('\n====================================\n');
fprintf(' AI EMBEDDED SYSTEM SIMULATOR\n');
fprintf('====================================\n');

command = upper(strtrim(input('Enter START to begin: ', 's')));

if command == "START"
    system_state = "ACTIVE";
    disp('System started successfully.');
else
    disp('Invalid command. Simulator stopped.');
end

%% MODULE 5: MULTI-SENSOR FAULT DETECTION

fault_detected = false;

if system_state == "ACTIVE"

    for i = 1:simulation_time

        fprintf('\nReading %d\n', i);

        fprintf('Temperature: %.2f C\n', temperature(i));
        fprintf('Voltage: %.2f V\n', voltage(i));
        fprintf('Current: %.2f A\n', current(i));

        reading_has_fault = false;

        % Temperature check

        if temperature(i) > temperature_limit

            fault_reason = "High Temperature";
            fault_value = temperature(i);

            fault_log{end+1} = sprintf( ...
                'Reading %d | %s | %.2f C', ...
                i, fault_reason, fault_value);

            fprintf('FAULT: %s\n', fault_reason);
            reading_has_fault = true;

        end

        % Voltage check

        if voltage(i) < voltage_min || voltage(i) > voltage_max

            fault_reason = "Abnormal Voltage";
            fault_value = voltage(i);

            fault_log{end+1} = sprintf( ...
                'Reading %d | %s | %.2f V', ...
                i, fault_reason, fault_value);

            fprintf('FAULT: %s\n', fault_reason);
            reading_has_fault = true;

        end

        % Current check

        if current(i) > current_limit

            fault_reason = "High Current";
            fault_value = current(i);

            fault_log{end+1} = sprintf( ...
                'Reading %d | %s | %.2f A', ...
                i, fault_reason, fault_value);

            fprintf('FAULT: %s\n', fault_reason);
            reading_has_fault = true;

        end

        % System state management

        if reading_has_fault

            system_state = "SAFE";
            fault_detected = true;

            fprintf('System State: SAFE\n');

        else

            fprintf('System State: %s\n', system_state);

        end

    end

end

%% MODULE 6: SAVE FAULT LOG

if ~isempty(fault_log)

    fault_table = table( ...
        string(fault_log(:)), ...
        'VariableNames', {'FaultDetails'});

    writetable(fault_table, 'fault_log.csv');

    disp('Fault history saved to fault_log.csv');

else

    disp('No faults recorded.');

end

%% MODULE 7: AI-ASSISTED DIAGNOSTICS

if fault_detected

    fprintf('\n====================================\n');
    fprintf(' CONNECTING TO AI DIAGNOSTIC SYSTEM\n');
    fprintf('====================================\n');

    apiKey = getenv('GROQ_API_KEY');

    if isempty(apiKey)

        disp('Groq API key not found.');

    else

        % Send all detected faults to the AI

        fault_summary = strjoin(fault_log, newline);

        prompt = sprintf([ ...
            'You are an advisory diagnostic assistant for a ' ...
            'software-based embedded systems simulator.\n\n' ...
            'Detected fault history:\n%s\n\n' ...
            'Explain the faults, possible causes and what ' ...
            'an engineer should investigate.\n' ...
            'Separate confirmed observations from hypotheses. ' ...
            'Do not invent hardware behaviour or physical shutdowns. ' ...
            'Do not claim a root cause without evidence. ' ...
            'MATLAB controls all safety decisions. ' ...
            'You provide advisory explanations only.' ...
            ], fault_summary);

        url = 'https://api.groq.com/openai/v1/chat/completions';

        messages = {struct( ...
            'role', 'user', ...
            'content', prompt)};

        requestBody = struct();
        requestBody.model = 'openai/gpt-oss-20b';
        requestBody.messages = messages;
        requestBody.max_completion_tokens = 500;
        requestBody.temperature = 0.3;

        headers = {
            'Authorization', ['Bearer ' apiKey];
            'Content-Type', 'application/json'
        };

        options = weboptions( ...
            'HeaderFields', headers, ...
            'MediaType', 'application/json', ...
            'Timeout', 60);

        try

            response = webwrite(url, requestBody, options);

            aiResponse = response.choices(1).message.content;

            fprintf('\n====================================\n');
            fprintf(' AI DIAGNOSTIC REPORT\n');
            fprintf('====================================\n');

            fprintf('%s\n', aiResponse);

        catch ME

            fprintf('\nAI diagnostic request failed:\n');
            fprintf('%s\n', ME.message);

        end

    end

end

%% MODULE 8: FINAL SYSTEM REPORT

fprintf('\n====================================\n');
fprintf(' FINAL SYSTEM REPORT\n');
fprintf('====================================\n');

fprintf('System State: %s\n', system_state);
fprintf('Fault Detected: %s\n', string(fault_detected));
fprintf('Total Faults: %d\n', length(fault_log));

%% MODULE 9: TELEMETRY VISUALIZATION

figure;

subplot(3,1,1);
plot(time, temperature);
yline(temperature_limit, '--r', 'Temperature Limit');
title('Temperature Telemetry');
ylabel('Temperature (C)');
grid on;

subplot(3,1,2);
plot(time, voltage);
yline(voltage_min, '--r', 'Minimum');
yline(voltage_max, '--r', 'Maximum');
title('Voltage Telemetry');
ylabel('Voltage (V)');
grid on;

subplot(3,1,3);
plot(time, current);
yline(current_limit, '--r', 'Current Limit');
title('Current Telemetry');
ylabel('Current (A)');
xlabel('Time');
grid on;

sgtitle('Embedded System Monitoring Dashboard');

fprintf('\nSimulation completed.\n');
