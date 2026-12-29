% CP02 WP02-WP04. MATLAB reproduction of independently verified SciPy experiments.
% Not executed in MATLAB here. Requires Control System Toolbox.
clear; clc; close all;
Jp=.009; Jw=.000125; Kg=.4905;
a=Kg/Jp; b=1/Jp; c=1/Jw+b;
A=[0 1 0; a 0 0; -a 0 0]; B=[0;-b;c];
C=[1 0 0;0 0 1]; D=zeros(2,1);
S=diag([deg2rad(5),1,100]); As=S\(A*S); Bs=S\B;
sys=ss(A,B,C,D); disp(A); disp(B); disp(eig(A)); disp(pole(sys));
fprintf('Controllability rank = %d\n',rank(ctrb(As,Bs)));
sensors={[1 0 0],[0 0 1],C,eye(3)};
for k=1:numel(sensors)
    fprintf('Sensor %d observability rank = %d\n',k,rank(obsv(As,sensors{k}*S)));
end
opts=odeset('RelTol',1e-10,'AbsTol',1e-12);
rhs=@(x,u) [x(2);(Kg*sin(x(1))-u)/Jp;u/Jw-(Kg*sin(x(1))-u)/Jp];
%% WP02
figure; tiledlayout(2,1); ax1=nexttile; hold(ax1,'on'); grid(ax1,'on');
ax2=nexttile; hold(ax2,'on'); grid(ax2,'on');
for d=[2,5,15]
    x0=[deg2rad(d);0;0];
    [t,xN]=ode45(@(t,x)rhs(x,0),0:.001:.5,x0,opts);
    [~,xL]=ode45(@(t,x)A*x,0:.001:.5,x0,opts);
    plot(ax1,t,rad2deg(xN(:,1)),t,rad2deg(xL(:,1)),'--');
    plot(ax2,t,xN(:,2),t,xL(:,2),'--');
    fprintf('theta0=%g deg, final nonlinear %.6f, linear %.6f deg\n',d,rad2deg(xN(end,1)),rad2deg(xL(end,1)));
end
xlabel(ax1,'Time [s]'); ylabel(ax1,'Angle [deg]');
xlabel(ax2,'Time [s]'); ylabel(ax2,'Body speed [rad/s]');
legend(ax1,'2 deg nonlinear','2 deg linear','5 deg nonlinear','5 deg linear','15 deg nonlinear','15 deg linear');
%% WP03
Q=diag([1/deg2rad(5)^2,1,1/100^2]); R=100;
Kpp=place(As,Bs,[-5 -6 -7])/S;
Klqr=lqr(A,B,Q,R);
Kselected=lqr(A,B,Q,4*R);
Kangle=lqr(A,B,diag([4*Q(1,1),Q(2,2),Q(3,3)]),R);
gains={Kpp,Klqr,Kselected,Kangle};
names={'PP','LQR','LQR R x4','LQR Qtheta x4'};
x0=[deg2rad(5);0;0]; ts=0:.001:4;
figure; tiledlayout(3,1);
ax=[nexttile;nexttile;nexttile];
for j=1:3, hold(ax(j),'on'); grid(ax(j),'on'); end
for j=1:4
    K=gains{j}; disp(eig(A-B*K));
    [t,x]=ode45(@(t,x)rhs(x,-K*x),ts,x0,opts);
    u=-x*K';
    plot(ax(1),t,rad2deg(x(:,1)),'DisplayName',names{j});
    plot(ax(2),t,u,'DisplayName',names{j});
    plot(ax(3),t,x(:,3),'DisplayName',names{j});
    fprintf('%s: peak torque %.6f Nm, peak wheel %.6f rad/s\n',names{j},max(abs(u)),max(abs(x(:,3))));
end
ylabel(ax(1),'Angle [deg]'); ylabel(ax(2),'Torque [Nm]'); ylabel(ax(3),'Relative wheel speed [rad/s]'); xlabel(ax(3),'Time [s]'); legend(ax(1),'show');
%% WP04
% Explicit pole assignment (dual place yields other valid gains).
L=[33 0;324.5 0;-54.5 16]; disp(eig(A-L*C));
assert(max(abs(sort(eig(A-L*C))-[-18;-16;-15]))<1e-8);
noise=@(t)[deg2rad(.1)*sin(2*pi*17*t);.5*sin(2*pi*23*t)];
figure; tiledlayout(2,1); ax1=nexttile; hold(ax1,'on'); grid(ax1,'on');
ax2=nexttile; hold(ax2,'on'); grid(ax2,'on');
for noisy=[0 1]
    [t,z]=ode45(@(t,z)obsrhs(t,z,A,B,C,L,Kselected,rhs,noise,noisy),ts,[x0;zeros(3,1)],opts);
    x=z(:,1:3); h=z(:,4:6); u=-h*Kselected'; err=h-x;
    plot(ax1,t,rad2deg(x(:,1))); plot(ax1,t,rad2deg(h(:,1)),'--');
    plot(ax2,t,rad2deg(err(:,1)));
    rmsErr=sqrt(mean(err(t>=1,:).^2,1));
    fprintf('Observer noisy=%d: RMS errors [rad, rad/s, rad/s]=%g %g %g; peak torque %.6f Nm\n',noisy,rmsErr,max(abs(u)));
end
xlabel(ax1,'Time [s]'); ylabel(ax1,'Angle [deg]'); legend(ax1,'Clean true','Clean estimated','Noisy true','Noisy estimated');
xlabel(ax2,'Time [s]'); ylabel(ax2,'Angle estimation error [deg]'); legend(ax2,'Clean','Noisy');
function dz=obsrhs(t,z,A,B,C,L,K,rhs,noise,noisy)
    x=z(1:3); h=z(4:6); u=-K*h; y=C*x+noisy*noise(t);
    dz=[rhs(x,u);A*h+B*u+L*(y-C*h)];
end
