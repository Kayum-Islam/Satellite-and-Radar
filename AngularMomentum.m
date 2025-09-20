
clc;
clear;
close all;

I1 = 10;        
omega1 = 5;      
I2 = linspace(I1, 1, 100); 
omega2 = (I1 * omega1) ./ I2;


figure;
plot(I2, omega2, 'b', 'LineWidth', 2);
xlabel('Moment of Inertia (kg*m^2)');
ylabel('Angular Velocity (rad/s)');
title('Conservation of Angular Momentum');
grid on;
hold on;


plot(I1, omega1, 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r');
text(I1, omega1, ' Initial State', ...
    'VerticalAlignment', 'bottom', 'HorizontalAlignment', 'right');
