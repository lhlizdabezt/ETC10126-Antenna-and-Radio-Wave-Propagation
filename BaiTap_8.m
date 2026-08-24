clc; clear; close all;

% =========================Do thi 3D=======================================
theta = 0:pi/100:pi/2;
phi = 0:2*pi/100:2*pi;
[phi,theta] = meshgrid(phi,theta);
B0 = 1;
r = B0*cos(theta);  % goc phuong vi

[x,y,z] = sph2cart(phi,pi/2 - theta,r);

figure(1)
surf(x,y,z)
xlabel('x'); ylabel('y'); zlabel('z')
grid on

%=========================Do thi 2D polar theta ===========================
theta1 = 0:0.01:pi/2;
r1 = B0*cos(theta1);
theta2 = pi/2:0.01:3*pi/2;
r2 = zeros(1,length(theta2));
theta3 = 3*pi/2:0.01:2*pi;
r3 = flip(r1);

theta = [theta1 theta2 theta3];
r = [r1 r2 r3];

figure(2)
h = polarplot(theta,r,'-r','linewidth',1.5);
ax = ancestor(h, 'polaraxes');
ax.ThetaZeroLocation = 'top';
ax.ThetaDir = 'clockwise';
