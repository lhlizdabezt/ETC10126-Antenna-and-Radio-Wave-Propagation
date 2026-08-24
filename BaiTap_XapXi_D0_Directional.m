clc; clear; close all;

n = 1:450;

% ============= D0 Exact
D0_Exact = 2*(n + 1);

theta_1r = 2*acos((0.5).^(1./n));
theta_2r = theta_1r;

% ============== Approximate D0 Kraus
D0_Kraus = 4 *pi ./(theta_1r .*theta_2r);

% ============== Approximate D0 Tai and Pereira
D0_TaiPer = 32 *log(2) ./(theta_1r.^2 + theta_2r.^2);

% ============== HPBW
HPBW = theta_1r;

figure(1)
yyaxis left
plot(n,D0_Exact,'m-','linewidth',1.8); hold on;
plot(n,D0_Kraus,'b--','linewidth',1.8);
plot(n,D0_TaiPer,'g:','linewidth',2.2);
xlabel('n'); ylabel('D_0');

yyaxis right
plot(n,HPBW,'r-.','linewidth',1.8);
xlabel('n'); ylabel('HPBW');
legend('Exact','Kraus','Tai and Pereira','HPBW');

axes('position',[0.25 0.25 0.5 0.5])
box on
index = 1:10;
plot(n(index),D0_Exact(index),'m-','linewidth',1.8); hold on;
plot(n(index),D0_Kraus(index),'b--','linewidth',1.8);
plot(n(index),D0_TaiPer(index),'g:','linewidth',2.2);
axis tight
