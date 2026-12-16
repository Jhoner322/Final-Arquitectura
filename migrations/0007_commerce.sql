ALTER TABLE transactions ADD COLUMN payment_method TEXT;
ALTER TABLE transactions ADD COLUMN delivery_place TEXT;
ALTER TABLE transactions ADD COLUMN delivery_at TEXT;
ALTER TABLE transactions ADD COLUMN delivery_proposer TEXT;
ALTER TABLE transactions ADD COLUMN delivery_confirmed INTEGER NOT NULL DEFAULT 0;
DROP TRIGGER sale_hold;
CREATE TRIGGER sale_hold BEFORE UPDATE OF status ON transactions WHEN OLD.type='sale' AND OLD.status='accepted' AND NEW.status='held' BEGIN
 SELECT CASE WHEN NOT EXISTS(SELECT 1 FROM listings WHERE id=OLD.listing_id AND status='active') THEN RAISE(ABORT,'listing unavailable') END;
 SELECT CASE WHEN COALESCE((SELECT balance FROM wallet_balances WHERE wallet_id=(SELECT id FROM wallets WHERE user_id=OLD.buyer_id) AND bucket='available'),0)<OLD.amount THEN RAISE(ABORT,'insufficient balance') END;
 INSERT INTO wallet_movements(id,wallet_id,transaction_id,journal_id,bucket,signed_amount,idempotency_key) SELECT OLD.id||':debit',id,OLD.id,OLD.id,'available',-OLD.amount,OLD.id||':debit' FROM wallets WHERE user_id=OLD.buyer_id;
 INSERT INTO wallet_movements(id,wallet_id,transaction_id,journal_id,bucket,signed_amount,idempotency_key) SELECT OLD.id||':hold',id,OLD.id,OLD.id,'held',OLD.amount,OLD.id||':hold' FROM wallets WHERE user_id=OLD.buyer_id;
 UPDATE listings SET status='reserved' WHERE id=OLD.listing_id;
END;
CREATE TRIGGER commerce_notice AFTER UPDATE OF status ON transactions WHEN NEW.type='sale' AND OLD.status<>NEW.status AND NEW.status IN ('accepted','held') BEGIN
 INSERT INTO notifications(id,user_id,body) VALUES(lower(hex(randomblob(16))),NEW.buyer_id,CASE NEW.status WHEN 'accepted' THEN 'Compra aceptada: realiza el pago' ELSE 'Pago simulado confirmado; fondos retenidos' END);
 INSERT INTO notifications(id,user_id,body) SELECT lower(hex(randomblob(16))),NEW.seller_id,'Pago simulado confirmado; coordina la entrega' WHERE NEW.status='held';
END;
CREATE TRIGGER commerce_request AFTER INSERT ON transactions WHEN NEW.type='sale' BEGIN
 INSERT INTO notifications(id,user_id,body) VALUES(lower(hex(randomblob(16))),NEW.seller_id,'Nueva solicitud de compra');
END;
