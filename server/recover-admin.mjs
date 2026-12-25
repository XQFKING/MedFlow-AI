import {openLocal} from './db-node.js';import {createHash,randomBytes} from 'node:crypto';
const email=(process.argv[2]||'').trim().toLowerCase();if(!email){console.error('Run npm.cmd run recover:admin -- <your-admin-email>');process.exit(1)}
const db=openLocal(process.env.MEDFLOW_DB||'data/medflow-local.sqlite');
try{const u=await db.get("SELECT id FROM users WHERE role='admin' AND email=?",[email]);if(!u)throw Error('No administrator with that email.');
const code=randomBytes(16).toString('hex'),hash=createHash('sha256').update(code).digest('hex'),expires=Date.now()+30*60*1000,now=new Date().toISOString();
await db.batch([{sql:"UPDATE password_resets SET status='Expired',code_hash=NULL WHERE user_id=? AND status IN ('Pending','Issued')",args:[u.id]},{sql:"INSERT INTO password_resets(user_id,status,code_hash,expires,requested_at,issued_at) VALUES(?,'Issued',?,?,?,?)",args:[u.id,hash,expires,now,now]}]);
console.log('ADMIN RECOVERY CODE: '+code+'\nExpires in 30 minutes. Open Admin → Forgot password → I already have a code.');
}catch(e){console.error(e.message);process.exitCode=1}finally{db.close()}
