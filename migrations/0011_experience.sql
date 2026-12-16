ALTER TABLE notifications ADD COLUMN target_page TEXT;
ALTER TABLE notifications ADD COLUMN transaction_id TEXT;
DROP TRIGGER commerce_notice;
CREATE TRIGGER commerce_notice AFTER UPDATE OF status ON transactions WHEN NEW.type='sale' AND OLD.status<>NEW.status AND NEW.status IN ('accepted','held') BEGIN
 INSERT INTO notifications(id,user_id,body,target_page,transaction_id) VALUES(lower(hex(randomblob(16))),NEW.buyer_id,CASE NEW.status WHEN 'accepted' THEN 'Compra aceptada: realiza el pago' ELSE 'Pago simulado confirmado; fondos retenidos' END,'transactions',NEW.id);
 INSERT INTO notifications(id,user_id,body,target_page,transaction_id) SELECT lower(hex(randomblob(16))),NEW.seller_id,'Pago simulado confirmado; coordina la entrega','transactions',NEW.id WHERE NEW.status='held';
END;
DROP TRIGGER commerce_request;
CREATE TRIGGER commerce_request AFTER INSERT ON transactions WHEN NEW.type='sale' BEGIN
 INSERT INTO notifications(id,user_id,body,target_page,transaction_id) VALUES(lower(hex(randomblob(16))),NEW.seller_id,'Nueva solicitud de compra','transactions',NEW.id);
END;
DROP TRIGGER review_date;
CREATE TRIGGER review_date AFTER INSERT ON reviews BEGIN
 UPDATE reviews SET created_at=CURRENT_TIMESTAMP WHERE id=NEW.id;
 INSERT INTO notifications(id,user_id,body,target_page,transaction_id) VALUES(lower(hex(randomblob(16))),NEW.target_id,'Recibiste una nueva reseña','transactions',NEW.transaction_id);
END;
DROP TRIGGER sale_cancel_notice;
CREATE TRIGGER sale_cancel_notice AFTER UPDATE OF status ON transactions WHEN NEW.type='sale' AND OLD.status IN ('requested','accepted') AND NEW.status='cancelled' BEGIN
 INSERT INTO notifications(id,user_id,body,target_page,transaction_id) VALUES(lower(hex(randomblob(16))),NEW.buyer_id,'Solicitud de compra cancelada','transactions',NEW.id);
 INSERT INTO notifications(id,user_id,body,target_page,transaction_id) VALUES(lower(hex(randomblob(16))),NEW.seller_id,'Solicitud de compra cancelada','transactions',NEW.id);
END;
