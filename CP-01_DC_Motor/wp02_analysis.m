V  = 12;      % Besleme gerilimi [V]
R  = 2;       % Sargi direnci [Ohm]
L  = 10e-3;   % Sargi enduktansi [H]
Kt = 0.05;    % Tork sabiti [Nm/A]
Ke = 0.05;    % Back-EMF sabiti [V/(rad/s)]
J  = 1e-4;    % Rotor ataleti [kg*m^2]
b  = 1e-4;    % Viskoz surtunme katsayisi [Nm*s/rad]

%% Transfer Function
num = Kt;
den = [L*J, R*J + L*b, R*b + Ke*Kt];

G = tf(num, den)

%% System Analysis
figure;
pzmap(G)

pole(G)
damp(G)

%% Step Response
figure;
step(V*G);
grid on;
title('Motor Step Response');

G0 = dcgain(G)
wss = V * G0
rpm = wss * 60 / (2*pi)

%% Time-Domain Characteristics
info = stepinfo(V*G);
fprintf('Rise time: %.4f s\nSettling time: %.4f s\n', ...
    info.RiseTime, info.SettlingTime);

OS = info.Overshoot

%% Impulse Response
figure;
impulse(G);
grid on;
title('Motor Impulse Response');

[y, t] = impulse(G);

[omega_max, idx] = max(y);
t_max = t(idx);

omega_max
t_max
