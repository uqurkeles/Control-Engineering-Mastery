% CP01-WP01 | mathematical modeling
% Run from MATLAB; requires Control System Toolbox.
% This script has not yet been executed in the user's MATLAB environment.
clear; clc;
run(fullfile(fileparts(mfilename('fullpath')), 'parameters.m'));

% Transfer function: angular speed / armature voltage, TL=0.
G = tf(Kt, [L*J, L*b+R*J, R*b+Kt*Ke]);

% x=[i;omega], u=[Va;TL], y=[omega;i].
A = [-R/L, -Ke/L; Kt/J, -b/J];
B = [1/L, 0; 0, -1/J];
C = [0, 1; 1, 0];
D = zeros(2,2);
sys = ss(A,B,C,D);
sys.StateName = {'i','omega'};
sys.InputName = {'Va','TL'};
sys.OutputName = {'omega','i'};

disp('Speed transfer function:'); disp(G);
disp('State-space speed/voltage transfer function:'); disp(tf(sys(1,1)));
disp('Poles (1/s):'); disp(pole(G));
disp('State matrix eigenvalues (1/s):'); disp(eig(A));
disp('Coupled modal time constants (s):'); disp(-1./pole(G));

% Static equilibrium at Va=12 V, TL=0.
x_ss = -(A\(B*[Va;0]));
fprintf('Speed: %.4f rad/s = %.2f rpm\n',x_ss(2),x_ss(2)*60/(2*pi));
fprintf('Current: %.4f A\n',x_ss(1));
fprintf('DC gain: %.6f (rad/s)/V\n',dcgain(G));

% Check equivalent models numerically (DC gain and poles).
assert(abs(dcgain(G)-dcgain(sys(1,1))) < 1e-9);
assert(norm(sort(pole(G))-sort(eig(A)),inf) < 1e-8);

% Inertia sensitivity (same R,L,Kt,Ke,b and supply).
J2 = 2*J;
G2 = tf(Kt,[L*J2,L*b+R*J2,R*b+Kt*Ke]);
disp('Poles for twice the inertia:'); disp(pole(G2));
fprintf('DC gain with doubled inertia: %.6f (rad/s)/V\n',dcgain(G2));
