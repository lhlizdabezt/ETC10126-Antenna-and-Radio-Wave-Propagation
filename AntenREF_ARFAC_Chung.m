clc; clear; close all;
Co = 3*10^8;  Fo = 2.6*10^9;
lambda = Co/Fo;
k = 2*pi/lambda;

N = 4;
d = 0.35*lambda;
beta =  k * d;


% ============ ?? th? 3D============
theta = 0:pi/100:pi; % goc ngang
phi = 0:2*pi/100:2*pi;
[phi,theta] = meshgrid(phi,theta);

% -------- Anten tham chieu
r_ref = sin(theta);

[x,y,z] = sph2cart(phi,pi/2 - theta,r_ref);
figure(1)
surf(x,y,z)
xlabel('x'); ylabel('y'); zlabel('z')
grid on

% -------- AFRAC
xi = beta + k *d *sin(theta) .*sin(phi);
r_ARFAC = 1/N * abs(sin(xi*N/2) ./ sin(xi/2));

[x,y,z] = sph2cart(phi,pi/2 - theta,r_ARFAC);
figure(2)
surf(x,y,z)
xlabel('x'); ylabel('y'); zlabel('z')
grid on

% -------- Toan Mang
r = r_ref .* r_ARFAC;

[x,y,z] = sph2cart(phi,pi/2 - theta,r);
figure(3)
surf(x,y,z)
xlabel('x'); ylabel('y'); zlabel('z')
grid on
