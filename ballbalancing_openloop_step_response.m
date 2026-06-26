clc; clear; close all;

g = 9.81;           % Gravity (m/s^2)
K = (3/5) * g;      % System Gain (approx 5.886)

num = [K];
den = [1 0 0];

G = tf(num, den);

disp('Open Loop Transfer Function G(s):');
disp(G);

figure(1);
step(G);
title('Open-Loop Step Response (Unstable)');
xlabel('Time (seconds)');
ylabel('Position x(t)');
grid on;

Kp = 2;  % Proportional Gain
Kd = 3;  % Derivative Gain
C = tf([Kd, Kp], [1]); % Controller Transfer Function

% Create Closed Loop System T(s) = (C*G) / (1 + C*G)
Sys_CL = feedback(C * G, 1);

figure(2);
step(Sys_CL);
title('Closed-Loop Step Response (with PD Controller)');
xlabel('Time (seconds)');
ylabel('Position x(t)');
grid on;

disp('Closed Loop Transfer Function T(s):');
disp(Sys_CL);