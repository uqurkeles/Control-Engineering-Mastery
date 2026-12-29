// Independent RK4 verification for CP02-WP01 (Node.js or other JS runtime).
const Jp=.005+.1*.2**2,Jw=.5*.1*.05**2,K=.25*.12*9.81+.1*.2*9.81;
function f(x,u){let a=(K*Math.sin(x[0])-u)/Jp;return [x[1],a,u/Jw-a]}
function e(x){return .5*Jp*x[1]**2+.5*Jw*(x[1]+x[2])**2+K*Math.cos(x[0])}
function run(angle,dt,u=0){let x=[angle*Math.PI/180,0,0],ini=e(x),err=0,spinerr=0,series=[{t:0,angle,w:0,rel:0}],crossing=null;
for(let i=1;i<=Math.round(.5/dt);i++){let add=(x,k,a)=>x.map((v,j)=>v+a*k[j]);let k1=f(x,u),k2=f(add(x,k1,dt/2),u),k3=f(add(x,k2,dt/2),u),k4=f(add(x,k3,dt),u);let old=x;x=x.map((v,j)=>v+dt*(k1[j]+2*k2[j]+2*k3[j]+k4[j])/6);
err=Math.max(err,Math.abs(e(x)-ini));spinerr=Math.max(spinerr,Math.abs(x[1]+x[2]));if(crossing===null&&Math.abs(x[0])>=Math.PI/6&&Math.abs(old[0])<Math.PI/6)crossing=(i-1+(Math.PI/6-Math.abs(old[0]))/(Math.abs(x[0])-Math.abs(old[0])))*dt;if(i%Math.round(.025/dt)===0)series.push({t:+(i*dt).toFixed(5),angle:x[0]*180/Math.PI,w:x[1],rel:x[2]});}
return {angle0:angle,finalAngle:x[0]*180/Math.PI,bodySpeed:x[1],relativeSpeed:x[2],energyError:err,spinError:spinerr,crossing30:crossing,series}}
const cases=[0,2,5].map(a=>{let coarse=run(a,.001),fine=run(a,.0005);return {...fine,stepHalvingAngleError:Math.abs(fine.finalAngle-coarse.finalAngle)}});
console.log(JSON.stringify({Jp,Jw,K,cases,check:f([0,0,0],.01)},null,2));
