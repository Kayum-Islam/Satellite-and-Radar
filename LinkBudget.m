
clc;
clear;
close all;

k = 1.38e-23;          
T = 290;                
B = 1e6;                
f = 12e9;              
c = 3e8;                
lambda = c / f;        

Pt_dBW = 50;            
Gt_dBi = 45;            
Gr_dBi = 30;           
Pt = 10^(Pt_dBW / 10);  
Gt = 10^(Gt_dBi / 10);  
Gr = 10^(Gr_dBi / 10);  
d_km = linspace(500, 42000, 500); 
d_m = d_km * 1e3;                 
FSPL = (4 * pi * d_m / lambda).^2;

Pr = Pt * Gt * Gr ./ FSPL;      
Pr_dBW = 10 * log10(Pr);        

N = k * T * B;                   
SNR_linear = Pr ./ N;
SNR_dB = 10 * log10(SNR_linear);

figure;

subplot(2,1,1);
plot(d_km, SNR_dB, 'b', 'LineWidth', 2);
xlabel('Distance (km)');
ylabel('SNR (dB)');
title('SNR vs. Distance for Satellite Link');
grid on;

subplot(2,1,2);
plot(d_km, Pr_dBW, 'r', 'LineWidth', 2);
xlabel('Distance (km)');
ylabel('Received Power (dBW)');
title('Received Power vs. Distance');
grid on;
