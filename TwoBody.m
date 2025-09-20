
clc;
clear;
G = 6.67430e-11; 

M1 = 5.972e24; 
M2 = 7.348e22; 

r0 = [384400e3; 0]; 
v0 = [0; 400];      

dt = 100;         
T = 27.3 * 24 * 3600; 
N = round(T/dt);

r = zeros(2, N); 
v = zeros(2, N); 
r(:,1) = r0;
v(:,1) = v0;

for i = 1:N-1
    r_norm = norm(r(:,i));
    a = -G * (M1 + M2) * r(:,i) / r_norm^3;
    v(:,i+1) = v(:,i) + a * dt;
    r(:,i+1) = r(:,i) + v(:,i+1) * dt;
end

figure;
plot(r(1,:)/1e6, r(2,:)/1e6, 'b');
hold on;
plot(0, 0, 'ro', 'MarkerSize', 20, 'MarkerFaceColor', 'r'); 
xlabel('x (Mm)');
ylabel('y (Mm)');
title('Two-Body Simulation: Elliptical Orbit around Earth');
axis equal; 
grid on;
