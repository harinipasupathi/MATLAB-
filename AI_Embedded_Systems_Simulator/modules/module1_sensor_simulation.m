
%% MODULE 1: SENSOR SIMULATION

clc;
clear;
close all;

%% 1. Simulation settings

simulation_time = 100;
time = 1:simulation_time;

%% 2. Initial sensor values

base_temperature = 30;
base_voltage = 12;
base_current = 1.5;

%% 3. Generate sensor readings

temperature = base_temperature + 2*randn(1, simulation_time);

voltage = base_voltage + 0.2*randn(1, simulation_time);

current = base_current + 0.1*randn(1, simulation_time);

%% 4. Display average readings

fprintf('--- SENSOR TELEMETRY ---\n');

fprintf('Average Temperature: %.2f C\n', mean(temperature));

fprintf('Average Voltage: %.2f V\n', mean(voltage));

fprintf('Average Current: %.2f A\n', mean(current));

%% 5. Plot sensor readings

figure;

subplot(3,1,1);
plot(time, temperature);
title('Temperature');
ylabel('Degrees C');
grid on;

subplot(3,1,2);
plot(time, voltage);
title('Voltage');
ylabel('Volts');
grid on;

subplot(3,1,3);
plot(time, current);
title('Current');
ylabel('Amperes');
xlabel('Time (seconds)');
grid on;

sgtitle('Embedded System Sensor Simulation');
