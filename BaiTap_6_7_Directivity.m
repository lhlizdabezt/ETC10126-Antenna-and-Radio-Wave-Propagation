clc; clear; close all;

%====================3D============================
theta = 0:pi/100:pi; % goc ngang
phi = 0:2*pi/100:2*pi;
[phi,theta] = meshgrid(phi,theta);
r1 = 4/pi * sin(theta);  % Bai__6
r2 = 3/2 * sin(theta).^2; % Bai__7

[x1,y1,z1] = sph2cart(phi,pi/2 - theta,r1);
[x2,y2,z2] = sph2cart(phi,pi/2 - theta,r2);

% Bai__6
figure(1)
surf(x1,y1,z1);
xlabel('x'); ylabel('y'); zlabel('z');
title('Bai 6')
grid on

% Bai__7
figure(2)
surf(x2,y2,z2);
xlabel('x'); ylabel('y'); zlabel('z')
title('Bai 7')
grid on


 %======================2D Polar Theta ====================

 theta1 = 0:pi/100:pi;
 r11 = 4/pi * sin(theta1);
 r21 = 3/2 * sin(theta1).^2;

 theta2 = pi:pi/100:2*pi;
 r12 = flip(r11);
 r22 = flip(r21);

 theta = [theta1 theta2];
 r1 = [r11 r12];
 r2 = [r21 r22];

figure(3)

h1 = polarplot(theta,r1,'-r','linewidth',1.5);
ax = ancestor(h1, 'polaraxes');
ax.ThetaZeroLocation = 'top';
ax.ThetaDir = 'clockwise';
hold on;

h2 = polarplot(theta,r2,'-b','linewidth',1.5);
ax = ancestor(h2, 'polaraxes');
ax.ThetaZeroLocation = 'top';
ax.ThetaDir = 'clockwise';

title('Mat cat 2D')
legend('Bai 6','Bai 7')
