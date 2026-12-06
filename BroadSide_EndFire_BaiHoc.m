clc; clear; close all;
Co = 3*10^8;  Fo = 2.6*10^9;
lambda = Co/Fo;
k = 2*pi/lambda;

N = 4;
d = 0.3*lambda;
beta = 0;

% Three-dimensional element pattern.
theta = 0: pi/100 :pi; % Polar angle from the positive z-axis
phi = 0: 2*pi/100 :2*pi;
[phi,theta] = meshgrid(phi,theta);

% Element amplitude
r_ref = sqrt(1 - sin(theta).^2 .* sin(phi).^2);

[x,y,z] = sph2cart(phi,pi/2 - theta,r_ref);
figure(1)
surf(x,y,z)
xlabel('x'); ylabel('y'); zlabel('z')
grid on

% Element amplitude in the x-z plane.
phi = 0;
theta = 0:0.01:2*pi;
% Element amplitude
r_Oxz = sqrt(1 - sin(theta).^2 .* sin(phi).^2);

figure(2);
h = polarplot(theta,r_Oxz,'-r','linewidth',1.5);
ax = ancestor(h, 'polaraxes');
ax.ThetaZeroLocation = 'top';
ax.ThetaDir = 'clockwise';

% Element amplitude in the x-y plane.
theta = pi/2;
phi = 0:0.01:2*pi;
% Element amplitude
r_Oxy = sqrt(1 - sin(theta).^2 .* sin(phi).^2);

figure(3);
h = polarplot(phi,r_Oxy,'-r','linewidth',1.5);
ax = ancestor(h, 'polaraxes');
ax.ThetaZeroLocation = 'top';
ax.ThetaDir = 'clockwise';


% Normalized array-factor amplitude
theta = 0:pi/100:pi; % Polar angle from the positive z-axis
phi = 0:2*pi/100:2*pi;
[phi,theta] = meshgrid(phi,theta);
xi = beta + k*d*cos(theta);
r_ARFAC = normalized_array_factor(xi, N);

[x,y,z] = sph2cart(phi,pi/2 - theta,r_ARFAC);
figure(4)
surf(x,y,z)
xlabel('x'); ylabel('y'); zlabel('z')
grid on

% Combined element and array-factor amplitude
r = r_ref .* r_ARFAC;

[x,y,z] = sph2cart(phi,pi/2 - theta,r);
figure(5)
surf(x,y,z)
xlabel('x'); ylabel('y'); zlabel('z')
grid on

% Combined amplitude in the x-z plane.
phi = 0;
theta = linspace(0, 2*pi, 1001);
% Element amplitude
r_ref = sqrt(1 - sin(theta).^2 .* sin(phi).^2);
% Normalized array-factor amplitude
xi = beta + k*d*cos(theta);
r_ARFAC = normalized_array_factor(xi, N);
% Combined element and array-factor amplitude
r = r_ref .* r_ARFAC;

outputFigure = figure(6);
outputFigure.Color = 'white';
h = polarplot(theta, r, 'Color', [0.07 0.31 0.55], 'LineWidth', 1.8);
ax = ancestor(h, 'polaraxes');
ax.ThetaZeroLocation = 'top';
ax.ThetaDir = 'clockwise';
% %

ax.Color = 'white';
ax.ThetaColor = [0.14 0.18 0.23];
ax.RColor = ax.ThetaColor;
ax.RAxisLocation = 30;
ax.GridColor = [0.54 0.6 0.66];
ax.GridAlpha = 0.45;
ax.Toolbar.Visible = 'off';
rlim(ax, [0 1]);
title(ax, {'Broadside amplitude pattern', ...
    'Four elements at 0.3 wavelengths, x-z plane'}, 'Color', ax.ThetaColor);
