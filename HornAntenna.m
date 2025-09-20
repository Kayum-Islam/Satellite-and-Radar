f = 10e9;          
c = 3e8;            
lambda = c / f;     

a = 5 * lambda;     
b = 4 * lambda;    

theta = linspace(-pi/2, pi/2, 1000); 
theta_deg = theta *180/pi;


E_theta = (sin(pi * a / lambda * sin(theta)) ./ (pi * a / lambda * sin(theta))).^2;
E_theta = abs(E_theta);
E_theta = E_theta / max(E_theta); 


E_dB = 10 * log10(E_theta);
E_dB(E_dB < -40) = -40;


figure;
subplot(2,1,1)
plot(theta_deg, E_dB, 'LineWidth', 2);
xlabel('Angle (degrees)');
ylabel('Normalized Gain (dB)');
title('Horn Antenna Approximate Radiation Pattern (E-plane)');
grid on;
axis([-90 90 -40 5]);


figure;
polar(theta, E_theta);
title('Horn Antenna Radiation Pattern (Polar Plot)');
