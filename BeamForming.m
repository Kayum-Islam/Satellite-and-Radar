% Beamforming in Uniform Linear Array
clc;
clear;

N = 8;              
d = 0.5;            
theta_steer = 30;   
theta = -90:0.1:90;

theta_rad = deg2rad(theta);
theta_steer_rad = deg2rad(theta_steer);

steer_vector = exp(1j*2*pi*d*(0:N-1)'*sin(theta_steer_rad));

AF = zeros(size(theta_rad));
for k = 1:length(theta_rad)
    a = exp(1j * 2 * pi * d * (0:N-1)' * sin(theta_rad(k)));
    AF(k) = steer_vector' * a;
end

AF = abs(AF);
AF = AF / max(AF); 
AF_dB = 20 * log10(AF);
AF_dB(AF_dB < -40) = -40;

figure;
plot(theta, AF_dB, 'b', 'LineWidth', 2);
xlabel('Angle (degrees)');
ylabel('Normalized Gain (dB)');
title(['Beamforming Pattern towards ', num2str(theta_steer), '°']);
grid on;
