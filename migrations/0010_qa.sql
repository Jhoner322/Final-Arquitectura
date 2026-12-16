CREATE TRIGGER sale_cancel_notice AFTER UPDATE OF status ON transactions WHEN NEW.type='sale' AND OLD.status IN ('requested','accepted') AND NEW.status='cancelled' BEGIN
 INSERT INTO notifications(id,user_id,body) VALUES(lower(hex(randomblob(16))),NEW.buyer_id,'Solicitud de compra cancelada');
 INSERT INTO notifications(id,user_id,body) VALUES(lower(hex(randomblob(16))),NEW.seller_id,'Solicitud de compra cancelada');
END;
