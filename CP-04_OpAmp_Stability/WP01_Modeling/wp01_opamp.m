A0  = 1e5;
GBW = 1e6;   % Hz
Ro  = 50;    % Ohm
beta = 1;

%% Dominant Pole
fp = GBW/A0;
wp = 2*pi*fp;

%% First-Order Open-Loop Model
num = A0;
den = [1/wp, 1];

A = tf(num, den)

%% Bode Diagram
figure;
bode(A);
grid on;
title('Op-Amp Open-Loop Frequency Response');

%% Stability Margins
figure;
margin(beta*A);
grid on;

%% System Analysis
pole(A)
dcgain(A)
bandwidth(A)

%% Closed-Loop Model
Acl = feedback(A, beta)

%% Closed-Loop Analysis
Acl_DC = dcgain(Acl)
Acl_DC_dB = 20*log10(Acl_DC)

p_cl = pole(Acl)

BW_cl = bandwidth(Acl);     % rad/s
BW_cl_Hz = BW_cl/(2*pi)      % Hz

%% Open-Loop vs Closed-Loop Bode
figure;
bode(A, Acl);
grid on;
legend('Open-Loop', 'Closed-Loop');
title('Open-Loop vs Closed-Loop Frequency Response');

%% Closed-Loop Step Response
figure;
step(Acl);
grid on;
title('Voltage Follower Step Response');

info = stepinfo(Acl)