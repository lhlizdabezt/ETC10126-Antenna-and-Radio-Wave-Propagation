clc; clear; close all;
Co = 3*10^8;  Fo = 2.6*10^9;
lambda = Co/Fo;
k = 2*pi/lambda;

N = 4;
d = 0.3*lambda;
beta = 0;

% ============ Do thi 3D============
theta = 0: pi/100 :pi; % goc ngang
phi = 0: 2*pi/100 :2*pi;
[phi,theta] = meshgrid(phi,theta);

% -------- Anten tham chieu
r_ref = sqrt(1 - sin(theta).^2 .* sin(phi).^2);

[x,y,z] = sph2cart(phi,pi/2 - theta,r_ref);
figure(1)
surf(x,y,z)
xlabel('x'); ylabel('y'); zlabel('z')
grid on

%============== Anten tham chieu -- Do thi 2D -- theta Oxz ================
phi = 0;
theta = 0:0.01:2*pi;
% -------- Anten tham chieu
r_Oyz = sqrt(1 - sin(theta).^2 .* sin(phi).^2);

figure(2);
h = polarplot(theta,r_Oyz,'-r','linewidth',1.5);
ax = ancestor(h, 'polaraxes');
ax.ThetaZeroLocation = 'top';
ax.ThetaDir = 'clockwise';

%============== Anten tham chieu -- Do thi 2D -- phi Oxy ==================
theta = pi/2;
phi = 0:0.01:2*pi;
% -------- Anten tham chieu
r_Oxy = sqrt(1 - sin(theta).^2 .* sin(phi).^2);

figure(3);
h = polarplot(phi,r_Oxy,'-r','linewidth',1.5);
ax = ancestor(h, 'polaraxes');
ax.ThetaZeroLocation = 'top';
ax.ThetaDir = 'clockwise';


% -------- AFRAC
theta = 0:pi/100:pi; % goc ngang
phi = 0:2*pi/100:2*pi;
[phi,theta] = meshgrid(phi,theta);
xi = beta + k*d*cos(theta);
r_ARFAC = 1/N * abs(sin(xi*N/2) ./ sin(xi/2));

[x,y,z] = sph2cart(phi,pi/2 - theta,r_ARFAC);
figure(4)
surf(x,y,z)
xlabel('x'); ylabel('y'); zlabel('z')
grid on

% -------- Toan Mang
r = r_ref .* r_ARFAC;

[x,y,z] = sph2cart(phi,pi/2 - theta,r);
figure(5)
surf(x,y,z)
xlabel('x'); ylabel('y'); zlabel('z')
grid on

%=========================Do thi 2D -- theta ==============================
phi = 0;
theta = 0:0.01:2*pi;
% -------- Anten tham chieu
r_ref = sqrt(1 - sin(theta).^2 .* sin(phi).^2);
% -------- AFRAC
xi = beta + k*d*cos(theta);
r_ARFAC = 1/N * abs(sin(xi*N/2) ./ sin(xi/2));
% -------- Toan Mang
r = r_ref .* r_ARFAC;

figure(6);
h = polarplot(theta,r,'-r','linewidth',1.5);
ax = ancestor(h, 'polaraxes');
ax.ThetaZeroLocation = 'top';
ax.ThetaDir = 'clockwise';
% %
