// Local demo only; no real accounts or funds.
import {randomBytes} from 'node:crypto';
const base=(process.env.DEMO_URL||'http://localhost:8787').replace(/\/$/,'')+'/api';
const key=process.env.ADMIN_SETUP_KEY;if(!key)throw Error('Define ADMIN_SETUP_KEY igual que en .dev.vars');
const pass=process.env.DEMO_PASSWORD||randomBytes(12).toString('hex');
async function api(path,body,token,method='POST',headers={}){const r=await fetch(base+path,{method,headers:{'Content-Type':'application/json',...(token?{Authorization:'Bearer '+token}:{}),...headers},...(body===undefined?{}:{body:JSON.stringify(body)})});const d=await r.json();if(!r.ok)throw Object.assign(new Error(`${path}: ${r.status} ${JSON.stringify(d)}`),{status:r.status});return d;}
const health=await api('/health',undefined,null,'GET');if(!health.demo)throw Error('Activa DEMO_MODE solo en local');
try{await api('/demo/setup-admin',{email:'admin@demo.invalid',password:process.env.DEMO_ADMIN_PASSWORD||pass},null,'POST',{'X-Setup-Key':key});}catch(e){if(e.status!==409)throw e;}
const admin=await api('/auth/login',{email:'admin@demo.invalid',password:process.env.DEMO_ADMIN_PASSWORD||pass});
const img=(id,w=800)=>`https://images.unsplash.com/photo-${id}?w=${w}&fit=crop`;
const people=[
['Valeria Quispe Mendoza','Ingeniería de Sistemas','400','1534528741775-53994a69da69','Me gusta programar y compartir materiales de estudio.',[
['sale','Laptop para estudiantes',125000,0,'1496181133206-80ce9b88a853','Equipo para programación y trabajos.\nEstado: Buen estado\nTiempo de uso: 1 año\nAccesorios: Cargador'],['sale','Libro de algoritmos',3500,0,'1544947950-fa07a98d237f','Material de estudio.\nEstado: Buen estado\nTiempo de uso: 6 meses'],['service','Tutoría de programación',1500,0,'1498050108023-c5249f4df085','Especialidad: Python básico\nDuración: 60 minutos\nModalidad: Presencial']]],
['Diego Ramírez Huamán','Ingeniería Civil','300','1500648767791-00dcc994a43e','Comparto equipos y materiales para clases.',[['sale','Teclado mecánico',9500,0,'1587829741301-dc798b83add3','Estado: Buen estado\nTiempo de uso: 8 meses\nAccesorios: Cable'],['rental','Calculadora científica',500,2000,'1611224923853-80b023f02d71','Alquiler por día.\nEstado: Operativo\nCondiciones: Devolver al día siguiente'],['sale','Audífonos inalámbricos',6500,0,'1505740420928-5e560c06d30e','Estado: Buen estado\nTiempo de uso: 4 meses']]],
['Camila Torres Flores','Administración','300','1531123897727-8f129e1688ce','Me interesa la organización y el aprendizaje colaborativo.',[['sale','Mochila universitaria',8500,0,'1553062407-98eeb64c6a62','Estado: Buen estado\nTiempo de uso: 3 meses'],['sale','Libro de administración',3000,0,'1543002588-bfa74002ed7e','Estado: Usado\nTiempo de uso: 1 semestre'],['service','Tutoría de Excel',2000,0,'1498050108023-c5249f4df085','Especialidad: Excel básico\nDuración: 60 minutos\nModalidad: Presencial']]],
['Alejandro Rojas García','Ingeniería de Sistemas','500','1506794778202-cbf6066e4bc1','Aficionado a la tecnología y al intercambio de materiales.',[['sale','Monitor para escritorio',28000,0,'1527443224154-c4a3942d3acf','Estado: Operativo\nTiempo de uso: 1 año'],['sale','Mouse inalámbrico',3500,0,'1527814050087-3793815479db','Estado: Buen estado\nTiempo de uso: 2 meses'],['barter','Libro de bases de datos',0,0,'1544947950-fa07a98d237f','Busco intercambiar por un libro de redes.\nEstado: Buen estado']]]];
for(const [i,[name,career,series,photo,bio,items]] of people.entries()){
 const email=`estudiante${i+1}@demo.invalid`;let uid;
 try{uid=(await api('/auth/register',{email,name,student_code:`DEMO-${i+1}`,career,series,password:pass})).id;}catch(e){if(e.status!==409)throw e;uid=(await api('/auth/login',{email,password:pass})).user.id;}
 await api(`/admin/users/${uid}/verify`,{},admin.token);
 const {token}=await api('/auth/login',{email,password:pass});
 await api('/me',{name,career,series,bio:'Perfil ficticio de demostración. '+bio,photo_url:img(photo,240),cover_url:img('1523050854058-8df90110c9f1',1200)},token,'PATCH');
 const existing=await api('/my-listings',undefined,token,'GET');
 for(const [type,title,price,deposit,photo,description] of items){if(existing.some(x=>x.title===title))continue;const listing=await api('/listings',{type,title,price,deposit,description:description+'\nEntrega: Campus UNSCH (simulación).',image_url:img(photo)},token);if(type==='service'){const start=new Date(Date.now()+7*86400000);await api(`/services/${listing.id}/sessions`,{start:start.toISOString(),end:new Date(+start+3600000).toISOString(),capacity:5,modality:'presential'},token);}}
 console.log('Perfil preparado:',email);
}
console.log('4 estudiantes y administrador preparados.');
