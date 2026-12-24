
%% MODULE 2: EMBEDDED SYSTEM STATE MANAGEMENT

clc;
clear;

%% 1. Initialize system

system_state = "IDLE";

fprintf('\n================================\n');
fprintf(' EMBEDDED SYSTEM CONTROLLER\n');
fprintf('================================\n');

%% 2. State machine loop

while true

    fprintf('\nCurrent System State: %s\n', system_state);

    fprintf('\nAvailable Commands:\n');
    fprintf('START - Start system\n');
    fprintf('STOP  - Stop system\n');
    fprintf('SAFE  - Enter safe mode (test)\n');
    fprintf('RESET - Reset safe mode\n');
    fprintf('QUIT  - Exit simulator\n');

    command = upper(strtrim(input('\nEnter command: ', 's')));

    %% 3. Process commands

    if command == "QUIT"

        fprintf('Shutting down simulator.\n');
        break;

    end

    switch system_state

        case "IDLE"

            if command == "START"
                system_state = "ACTIVE";
                disp('System started successfully.');

            else
                disp('Command not allowed in IDLE state.');
            end

        case "ACTIVE"

            if command == "STOP"
                system_state = "IDLE";
                disp('System stopped.');

            elseif command == "SAFE"
                system_state = "SAFE";
                disp('Protective mode activated.');

            else
                disp('Invalid command for ACTIVE state.');
            end

        case "SAFE"

            if command == "RESET"
                system_state = "IDLE";
                disp('System returned to IDLE.');

            else
                disp('System remains in SAFE mode.');
            end

        case "ERROR"

            disp('Critical error. Manual inspection required.');

    end

end

fprintf('\nSimulator terminated.\n');
