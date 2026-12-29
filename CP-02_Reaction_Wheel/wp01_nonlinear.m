% CP02-WP01 | Reaction wheel inverted pendulum, nonlinear model
% Model verified independently with RK4; this ode45 script has not been run in MATLAB.
clear; clc; close all;

mb = 0.25;    lb = 0.12;    Jb = 0.005;
mw = 0.10;    lw = 0.20;    rw = 0.05;
g = 9.81;
Jp = Jb + mw*lw^2;       % kg*m^2, body + wheel translation
Jw = 0.5*mw*rw^2;        % kg*m^2, wheel spin
K = g*(mb*lb + mw*lw);   % N*m, gravity torque coefficient
u = 0;                   % N*m, positive torque on wheel
% x=[theta (rad); body speed (rad/s); relative wheel speed (rad/s)]
a = @(x) (K*sin(x(1))-u)/Jp;
rhs = @(t,x) [x(2); a(x); u/Jw-a(x)];
energy = @(x) 0.5*Jp*x(:,2).^2 + 0.5*Jw*(x(:,2)+x(:,3)).^2 + K*cos(x(:,1));
tspan = 0:0.001:0.5;
initial_deg = [0 2 5];
opts = odeset('RelTol',1e-10,'AbsTol',1e-12);
figure; tiledlayout(2,1);
ax1 = nexttile; hold(ax1,'on'); grid(ax1,'on');
xlabel(ax1,'Time [s]'); ylabel(ax1,'Body angle [deg]');
ax2 = nexttile; hold(ax2,'on'); grid(ax2,'on');
xlabel(ax2,'Time [s]'); ylabel(ax2,'Relative wheel speed [rad/s]');

fprintf('Jp=%.6f kg*m^2; Jw=%.6f kg*m^2; K=%.4f N*m\n',Jp,Jw,K);
for k = 1:numel(initial_deg)
    x0 = [deg2rad(initial_deg(k));0;0];
    [t,x] = ode45(rhs,tspan,x0,opts);
    label = sprintf('theta(0) = %g deg',initial_deg(k));
    plot(ax1,t,rad2deg(x(:,1)),'DisplayName',label);
    plot(ax2,t,x(:,3),'DisplayName',label);
    E = energy(x);
    eErr = max(abs(E-E(1)));
    wErr = max(abs(x(:,2)+x(:,3)));
    fprintf('theta0=%g deg: theta(0.5)=%.6f deg, omega=%.6f rad/s, nu=%.6f rad/s, energy drift=%.3g J\n',initial_deg(k),rad2deg(x(end,1)),x(end,2),x(end,3),eErr);
    assert(eErr<1e-7 && wErr<1e-8,'Conservation check failed');
    if initial_deg(k)==0
        assert(max(abs(x(:)))<1e-10,'Exact upright equilibrium must remain still');
    else
        assert(x(end,1)>x0(1),'Uncontrolled trajectory should depart from upright');
    end
end
legend(ax1,'show','Location','northwest'); legend(ax2,'show','Location','southwest');
title(ax1,'Uncontrolled nonlinear body response');
title(ax2,'Wheel speed relative to body');
