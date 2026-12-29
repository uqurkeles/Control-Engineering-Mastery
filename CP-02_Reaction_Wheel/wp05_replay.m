% WP05 | Replay verified coupled-rigid-body numerical trajectories in MATLAB.
% This is a graphical replay, not a Simscape simulation. Not run in MATLAB here.
clear; clc; close all;
folder=fileparts(mfilename('fullpath'));
T=readtable(fullfile(folder,'wp05_traces.csv'),'TextType','string');
scenario="combined"; T=T(T.case==scenario,:);
t=T.time_s; th=deg2rad(T.theta_deg); nu=T.wheel_rel_speed_rad_s;
phi=cumtrapz(t,nu); % relative wheel angle reconstructed from downsampled speed
figure; tiledlayout(3,1);
nexttile; plot(t,T.theta_deg); yline(.1,'--'); yline(-.1,'--'); grid on; ylabel('Body angle [deg]');
nexttile; plot(t,T.command_Nm,'--',t,T.applied_Nm); grid on; ylabel('Torque [Nm]'); legend('Command','Applied');
nexttile; plot(t,nu); grid on; ylabel('Wheel speed [rad/s]'); xlabel('Time [s]');
figure('Name','Reaction wheel rigid-body replay');
ax=axes; hold(ax,'on'); grid(ax,'on'); axis(ax,'equal'); view(ax,35,20);
xlim(ax,[-.28 .28]); ylim(ax,[-.15 .15]); zlim(ax,[-.12 .30]);
xlabel('X [m]'); ylabel('Y [m]'); zlabel('Z [m]');
plot3([-0.08 .08 .08 -.08 -.08],[-.06 -.06 .06 .06 -.06],zeros(1,5),'k');
arm=plot3([0 0],[0 0],[0 .2],'LineWidth',8);
wheel=plot3(nan,nan,nan,'LineWidth',2);
spoke=plot3(nan,nan,nan,'LineWidth',3,'Color',[.9 .4 .1]);
ang=linspace(0,2*pi,80);
for k=1:height(T)
    a=th(k); Ry=[cos(a) 0 sin(a);0 1 0;-sin(a) 0 cos(a)];
    p=Ry*[0;0;.2]; xyz=Ry*[.05*cos(ang);zeros(size(ang));.2+.05*sin(ang)];
    set(arm,'XData',[0 p(1)],'YData',[0 p(2)],'ZData',[0 p(3)]);
    set(wheel,'XData',xyz(1,:),'YData',xyz(2,:),'ZData',xyz(3,:));
    endpoint=p+.05*[cos(a+phi(k));0;-sin(a+phi(k))];
    set(spoke,'XData',[p(1) endpoint(1)],'YData',[p(2) endpoint(2)],'ZData',[p(3) endpoint(3)]);
    title(sprintf('%s | t=%.2f s | theta=%.2f deg',scenario,t(k),T.theta_deg(k)));
    drawnow;
    if k>1,pause(t(k)-t(k-1));end
end
