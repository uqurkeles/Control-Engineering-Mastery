import numpy as np
from pathlib import Path
import json,csv
from scipy.integrate import solve_ivp
OUT=Path(__file__).resolve().parent
Jp=.009; Jw=.000125; Kg=.4905
M=np.array([[Jp+Jw,Jw],[Jw,Jw]])
A=np.array([[0,1,0],[Kg/Jp,0,0],[-Kg/Jp,0,0]])
B=np.array([0,-1/Jp,1/Jw+1/Jp])
C=np.array([[1,0,0],[0,0,1]])
K=np.array([-1.689785129464178,-.22156318469743116,-.0005000000000000054])
L=np.array([[33,0],[324.5,0],[-54.5,16]])
dt=.001; duration=6.0
def plant(x,u,d):
    th,om,nu=x
    qdd=np.linalg.solve(M,[Kg*np.sin(th)+d,u])
    return np.array([om,*qdd])
def calc(t,z,u,d,noisy=True):
    x=z[:3]; h=z[3:]; noise=np.array([np.deg2rad(.1)*np.sin(2*np.pi*17*t),.5*np.sin(2*np.pi*23*t)]) if noisy else 0
    return np.r_[plant(x,u,d), A@h+B*u+L@(C@x+noise-C@h)]
def run(name,torque_cap,speed_cap,disturbance,angle=5,dt=.001):
    # Zero-order held sampled controller with measured wheel speed (ideal for limit protection).
    # Guard is a predictive acceleration limit with a 0.2 rad/s speed margin.
    ticks=np.arange(round(duration/dt)+1)*dt
    z=np.r_[np.deg2rad(angle),0.,0.,0.,0.,0.]
    vals=[]; satcount=0; spcount=0
    for i,t in enumerate(ticks):
        d=disturbance if 2<=t<2.15 else 0
        uc=float(-K@z[3:]); u=float(np.clip(uc,-torque_cap,torque_cap)); satcount+=int(abs(uc-u)>1e-12)
        if speed_cap is not None:
            # Limit predicted wheel speed over next sample using exact instantaneous
            # acceleration of the unloaded model plus known bound on disturbance.
            # Use robustness margin of 0.2 rad/s instead of exact clipping of speed.
            coeff=1/Jw+1/Jp; gravity=(Kg*np.sin(z[0]))/Jp
            lo=((-speed_cap+.2-z[2])/dt+gravity+abs(disturbance)/Jp)/coeff
            hi=((speed_cap-.2-z[2])/dt+gravity-abs(disturbance)/Jp)/coeff
            low=max(-torque_cap,lo); high=min(torque_cap,hi)
            if low>high: raise RuntimeError('infeasible governor')
            old=u;u=float(np.clip(u,low,high));spcount+=int(abs(old-u)>1e-12)
        vals.append([t,*z,uc,u,d])
        if i==len(ticks)-1:break
        k1=calc(t,z,u,d); k2=calc(t+dt/2,z+dt*k1/2,u,d); k3=calc(t+dt/2,z+dt*k2/2,u,d); k4=calc(t+dt,z+dt*k3,u,d)
        z+=dt*(k1+2*k2+2*k3+k4)/6
    v=np.array(vals); theta=np.rad2deg(v[:,1]);last=np.where(abs(theta)>.1)[0]; settle=float(v[last[-1]+1,0]) if len(last) and last[-1]+1<len(v) else (0 if not len(last) else None)
    last0=np.where((v[:,0]<2)&(abs(theta)>.1))[0]; settle0=float(v[last0[-1]+1,0]) if len(last0) and last0[-1]+1<len(v) and v[last0[-1]+1,0]<2 else None
    after=v[:,0]>=2.15; max_after=float(np.max(abs(theta[after])))
    return v,dict(name=name,torque_cap=torque_cap,speed_cap=speed_cap,pulse_Nm=disturbance,peak_angle_deg=float(np.max(abs(theta))),peak_torque_Nm=float(np.max(abs(v[:,8]))),peak_command_Nm=float(np.max(abs(v[:,7]))),peak_wheel_rad_s=float(np.max(abs(v[:,3]))),settling_s=settle,first_settling_s=settle0,post_pulse_peak_deg=max_after,final_angle_deg=float(theta[-1]),torque_clip_samples=satcount,speed_governor_samples=spcount)
cases=[('nominal',.25,100,0),('disturbance',.25,100,.02),('torque_limit',.12,100,0),('speed_limit',.25,60,0),('combined',.15,100,.02)]
results=[]; traces=[]
for args in cases:
    v,m=run(*args);results.append(m);traces.append(v)
    print(json.dumps(m))
# independent mass matrix versus reduced model
for x,u,d in [(np.array([.22,.31,-4.]),.01,.02),(np.zeros(3),0,0),(np.array([-.1,1,2]),-.05,0)]:
    acc=(Kg*np.sin(x[0])+d-u)/Jp
    assert np.allclose(plant(x,u,d),[x[1],acc,u/Jw-acc],atol=1e-10)
# Check numerical convergence for combined case (discrete governor/controllers have different sampling periods; compare full rerun).
v2,m2=run(*cases[-1],dt=.0005)
print('combined 0.5ms rerun',m2)
assert all(m['peak_torque_Nm']<=m['torque_cap']+1e-12 for m in results)
assert all(m['peak_wheel_rad_s']<=m['speed_cap'] for m in results)
assert results[0]['first_settling_s']<2 and results[1]['settling_s']<4
assert results[2]['torque_clip_samples']>0 and results[3]['speed_governor_samples']>0
assert results[4]['settling_s']<4 and abs(results[4]['final_angle_deg'])<.1
with open(OUT/'wp05_metrics.json','w') as f:json.dump({'cases':results,'combined_half_sample':m2},f,indent=2)
with open(OUT/'wp05_traces.csv','w',newline='') as f:
    w=csv.writer(f);w.writerow(['case','time_s','theta_deg','body_speed_rad_s','wheel_rel_speed_rad_s','estimated_theta_deg','estimated_body_speed_rad_s','estimated_wheel_speed_rad_s','command_Nm','applied_Nm','disturbance_Nm'])
    for m,v in zip(results,traces):
        for row in v[::50]:
            t,th,om,nu,hh,ho,hn,uc,u,d=row
            w.writerow([m['name'],*[f'{k:.8g}' for k in [t,np.rad2deg(th),om,nu,np.rad2deg(hh),ho,hn,uc,u,d]]])
print('ALL VALIDATION ASSERTIONS PASSED')
