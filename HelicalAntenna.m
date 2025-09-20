clc;
clear;

N = 2;              
lambda = 0.2;       
C = lambda;         
alpha = 10;        
k = 2 * pi / lambda;

theta = linspace(0, pi, 1000); 


psi = k * C * cos(theta) + deg2rad(alpha);

E_theta = sin(theta) .* (sin(N * psi / 2) ./ sin(psi / 2));
E_theta = abs(E_theta);
E_theta = E_theta / max(E_theta); 

figure;
polar(theta, E_theta);
title('Normalized Radiation Pattern of Helical Antenna (Classic Polar Plot)');