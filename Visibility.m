
clc;
clear;
close all;
Re = 6371;          
h = 500;            
Rs = Re + h;        
T = 2 * pi * sqrt(Rs^3 / 398600); 

lat_gs = deg2rad(23.81);  
lon_gs = deg2rad(90.41); 

inclination = deg2rad(51.6);

dt = 10;           
t = 0:dt:3*T; 

omega = 2 * pi / T; 
theta = omega * t; 

x_sat = Rs * cos(theta);
y_sat = Rs * sin(theta) * cos(inclination);
z_sat = Rs * sin(theta) * sin(inclination);

x_gs = Re * cos(lat_gs) * cos(0); 
y_gs = Re * cos(lat_gs) * sin(0);
z_gs = Re * sin(lat_gs);
r_gs = [x_gs; y_gs; z_gs];

omega_E = 7.2921159e-5;

elevation = zeros(size(t));
visible = false(size(t));

for i = 1:length(t)
    rho = [x_sat(i); y_sat(i); z_sat(i)] - r_gs;
   
    rho_unit = rho / norm(rho);
    gs_unit = r_gs / norm(r_gs);
    
    elevation(i) = rad2deg(asin(dot(rho_unit, gs_unit)));
    
    if elevation(i) > 0
        visible(i) = true;
    end
end

figure;
plot(t/60, elevation, 'b'); hold on;
plot(t(visible)/60, elevation(visible), 'r');
xlabel('Time (minutes)');
ylabel('Elevation Angle (degrees)');
title('Satellite Pass Simulation');
legend('Elevation', 'Visible Pass');
