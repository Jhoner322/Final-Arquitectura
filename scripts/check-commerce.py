import sqlite3,pathlib
root=pathlib.Path(__file__).resolve().parents[1]
db=sqlite3.connect(':memory:')
for p in sorted((root/'migrations').glob('*.sql')): db.executescript(p.read_text())
for u in ('buyer','seller','other'):
 db.execute('INSERT INTO users(id,email,password_hash,name,status) VALUES(?,?,?,?,?)',(u,u+'@demo.invalid','test',u,'verified'))
 db.execute('INSERT INTO wallets(id,user_id) VALUES(?,?)',(u,u))
db.execute("INSERT INTO listings(id,owner_id,type,title,description,price) VALUES('l','seller','sale','Libro','Demo',1000)")
for t,b in [('t','buyer'),('t2','other'),('t3','buyer')]: db.execute("INSERT INTO transactions(id,listing_id,buyer_id,seller_id,type,amount,commission) VALUES(?,'l',?,'seller','sale',1000,50)",(t,b))
def status(t,s): db.execute('UPDATE transactions SET status=? WHERE id=?',(s,t))
def balance(u,b): return db.execute('SELECT COALESCE(SUM(signed_amount),0) FROM wallet_movements WHERE wallet_id=? AND bucket=?',(u,b)).fetchone()[0]
status('t3','cancelled'); assert db.execute("SELECT count(*) FROM notifications WHERE body='Solicitud de compra cancelada'").fetchone()[0]==2
status('t','accepted'); assert balance('buyer','held')==0
try: status('t','held'); raise AssertionError('unfunded payment accepted')
except sqlite3.IntegrityError: pass
db.execute("INSERT INTO wallet_movements(id,wallet_id,journal_id,bucket,signed_amount,idempotency_key) VALUES('r','buyer','r','available',2000,'r')")
status('t','held'); assert balance('buyer','held')==1000 and balance('buyer','available')==1000
status('t2','accepted')
try: status('t2','held'); raise AssertionError('double sale')
except sqlite3.IntegrityError: pass
status('t','completed'); assert balance('buyer','held')==0 and balance('seller','pending')==950
assert db.execute("SELECT status FROM listings WHERE id='l'").fetchone()[0]=='sold'
assert not db.execute('pragma foreign_key_check').fetchall()
print('OK: cancelación, avisos, aceptación sin débito, saldo insuficiente, retención, venta única, liquidación y comisión')
