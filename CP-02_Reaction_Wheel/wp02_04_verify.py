import numpy as np
from scipy.linalg import solve_continuous_are
from scipy.signal import place_poles
from scipy.integrate import solve_ivp
import json, csv
from pathlib import Path
OUT=Path(__file__).resolve().parent
np.set_printoptions(precision=8,suppress=True)
Jp=.009; Jw=.000125; Kg=.4905
a=Kg/Jp; b=1/Jp; c=1/Jw+b
A=np.array([[0,1,0],[a,0,0],[-a,0,0.]])
B=np.array([[0],[-b],[c]])
C=np.array([[1,0,0],[0,0,1.]])
D=np.zeros((2,1))
# Scale states for rank and design numerical conditioning: x=S*z.
S=np.diag([np.deg2rad(5),1.,100.]); Ai=np.linalg.solve(S,A@S); Bi=np.linalg.solve(S,B)
def ctrb(A,B): return np.hstack([B,A@B,A@A@B])
def obsv(A,C): return np.vstack([C,C@A,C@A@A])
sens=[np.array([[1.,0,0]]),np.array([[0.,0,1]]),C,np.eye(3)]
def rhs(x,u):
    acc=(Kg*np.sin(x[0])-u)/Jp
    return np.array([x[1],acc,u/Jw-acc])
def solve(fun,x0,t):
    return solve_ivp(fun,(t[0],t[-1]),x0,t_eval=t,rtol=1e-10,atol=1e-12).y.T
t=np.linspace(0,.5,501)
comp=[]
for d in [2,5,15]:
    x0=[np.deg2rad(d),0,0]
    nl=solve(lambda t,x:rhs(x,0),x0,t)
    lin=solve(lambda t,x:A@x,x0,t)
    comp.append(dict(angle0=d,nl=float(np.rad2deg(nl[-1,0])),lin=float(np.rad2deg(lin[-1,0])),max_error=float(np.max(np.abs(np.rad2deg(lin[:,0]-nl[:,0])))),nl_speed=float(nl[-1,1]),lin_speed=float(lin[-1,1])))
print('comp',comp)
print('ranks',np.linalg.matrix_rank(ctrb(Ai,Bi)),[np.linalg.matrix_rank(obsv(Ai,Cj@S)) for Cj in sens])
print('eig',np.linalg.eigvals(A))
# Design nominal full-state feedback. Q based on allowable scales.
Q=np.diag([1/np.deg2rad(5)**2,1,1/100**2])
R=np.array([[1/.1**2]])
F=place_poles(Ai,Bi,[-5,-6,-7]).gain_matrix@np.linalg.inv(S)
def lqr(Q,R):
    P=solve_continuous_are(A,B,Q,R)
    return np.linalg.solve(R,B.T@P)
LQ=lqr(Q,R)
t=np.linspace(0,4,4001)
x0=np.array([np.deg2rad(5),0.,0.])
def settle(x,t,lim):
    exceed=np.where(np.abs(x)>lim)[0]
    return float(t[exceed[-1]+1]) if len(exceed) and exceed[-1]+1<len(t) else (0. if not len(exceed) else None)
def metrics(X,U,t):
    return dict(settling_s=settle(X[:,0],t,np.deg2rad(.1)),peak_angle_deg=float(np.max(np.abs(np.rad2deg(X[:,0])))),peak_torque_Nm=float(np.max(np.abs(U))),peak_rel_wheel_rad_s=float(np.max(np.abs(X[:,2]))),peak_abs_wheel_rad_s=float(np.max(np.abs(X[:,1]+X[:,2]))),final_angle_deg=float(np.rad2deg(X[-1,0])),final_rel_wheel_rad_s=float(X[-1,2]))
metrics3={}; curves={}
for name,K in [('PP',F),('LQR',LQ),('LQR_Rx4',lqr(Q,4*R)),('LQR_Qthetax4',lqr(Q*np.array([[4,1,1],[1,1,1],[1,1,1]]),R))]:
    X=solve(lambda t,x:rhs(x,float((-K@x).item())),x0,t);U=(-X@K.T)[:,0]
    m=metrics(X,U,t);m.update(K=K.tolist()[0],poles=[[float(p.real),float(p.imag)] for p in np.linalg.eigvals(A-B@K)])
    metrics3[name]=m;curves[name]=(X,U)
print(json.dumps(metrics3,indent=2))
# Observer: select R x4 LQR (lower nominal effort than initial LQR).
K=lqr(Q,4*R)
# Scale output units for dual place numerical conditioning: y_scaled = T^-1 y.
T=np.diag([np.deg2rad(5),100.])
Ci=np.linalg.solve(T,C@S)
L=np.array([[33.,0.],[324.5,0.],[-54.5,16.]]) # explicit observer pole assignment
print('L',L,'poles',np.linalg.eigvals(A-L@C))
def noise(t):
    return np.array([np.deg2rad(.1)*np.sin(2*np.pi*17*t),.5*np.sin(2*np.pi*23*t)])
m4={}; curve4={}
for name,noisy in [('clean',False),('noisy',True)]:
    def aug(t,z):
        x=z[:3]; h=z[3:]; u=float((-K@h).item()); y=C@x+(noise(t) if noisy else 0)
        return np.r_[rhs(x,u), A@h+B[:,0]*u+L@(y-C@h)]
    Z=solve(aug,np.r_[x0,[0.,0.,0.]],t); X=Z[:,:3];H=Z[:,3:];U=(-H@K.T)[:,0];err=H-X; tail=t>=1.
    m=metrics(X,U,t);m.update(rms_after_1s=[float(y) for y in np.sqrt(np.mean(err[tail]**2,axis=0))],initial_error=err[0].tolist(),final_err=err[-1].tolist(),peak_error_angle_deg=float(np.max(np.abs(np.rad2deg(err[:,0])))),peak_error_body_speed=float(np.max(np.abs(err[:,1]))),angle_error_settling_s=settle(err[:,0],t,np.deg2rad(.1)))
    m4[name]=m;curve4[name]=(X,H,U)
print(json.dumps(m4,indent=2))
assert np.linalg.matrix_rank(ctrb(Ai,Bi))==3
assert [np.linalg.matrix_rank(obsv(Ai,Cj@S)) for Cj in sens]==[2,3,3,3]
assert np.max(np.abs(np.sort(np.linalg.eigvals(A-L@C))-np.array([-18,-16,-15])))<1e-8
for name in ['PP','LQR','LQR_Rx4']:
    m=metrics3[name]
    assert m['settling_s']<2 and m['peak_torque_Nm']<.25 and m['peak_rel_wheel_rad_s']<100 and m['peak_angle_deg']<6
for m in m4.values():
    assert m['settling_s']<2 and m['peak_torque_Nm']<.25 and m['peak_rel_wheel_rad_s']<100 and m['peak_angle_deg']<6
    assert m['rms_after_1s'][0]<np.deg2rad(.1) and m['rms_after_1s'][1]<.05 and m['rms_after_1s'][2]<.2
result={'A':A.tolist(),'B':B.tolist(),'C':C.tolist(),'D':D.tolist(),'eigenvalues':np.linalg.eigvals(A).tolist(),'ctrb_rank':3,'observability_ranks':[2,3,3,3],'comparison':comp,'controllers':metrics3,'observer_gain':L.tolist(),'observer_poles':np.linalg.eigvals(A-L@C).tolist(),'observer':m4}
with open(OUT/'wp02_04_metrics.json','w') as f: json.dump(result,f,indent=2)
# Save downsampled actual trajectories, with units in headers.
with open(OUT/'wp02_04_traces.csv','w',newline='') as f:
    wr=csv.writer(f);wr.writerow(['WP','case','time_s','body_angle_deg','body_speed_rad_s','relative_wheel_speed_rad_s','torque_Nm','estimated_angle_deg','estimated_body_speed_rad_s','estimated_relative_wheel_speed_rad_s'])
    ts=np.linspace(0,.5,501)
    for deg in [2,5,15]:
        z0=[np.deg2rad(deg),0,0]
        for label,fun in [('nonlinear',lambda t,x:rhs(x,0)),('linear',lambda t,x:A@x)]:
            X=solve(fun,z0,ts)
            for ti,x in zip(ts[::50],X[::50]):wr.writerow(['WP02',f'{deg}deg_{label}',f'{ti:.3f}',f'{np.rad2deg(x[0]):.8g}',f'{x[1]:.8g}',f'{x[2]:.8g}',0,'','',''])
    for name,(X,U) in curves.items():
        for ti,x,u in zip(t[::100],X[::100],U[::100]):wr.writerow(['WP03',name,f'{ti:.3f}',f'{np.rad2deg(x[0]):.8g}',f'{x[1]:.8g}',f'{x[2]:.8g}',f'{u:.8g}','','',''])
    for name,(X,H,U) in curve4.items():
        for ti,x,h,u in zip(t[::100],X[::100],H[::100],U[::100]):wr.writerow(['WP04',name,f'{ti:.3f}',f'{np.rad2deg(x[0]):.8g}',f'{x[1]:.8g}',f'{x[2]:.8g}',f'{u:.8g}',f'{np.rad2deg(h[0]):.8g}',f'{h[1]:.8g}',f'{h[2]:.8g}'])
print('ALL VALIDATION ASSERTIONS PASSED')
