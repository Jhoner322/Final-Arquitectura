CREATE TRIGGER dispute_refund AFTER UPDATE OF status ON transactions WHEN OLD.status='disputed' AND NEW.status='cancelled' BEGIN
 INSERT INTO wallet_movements(id,wallet_id,transaction_id,journal_id,bucket,signed_amount,idempotency_key) SELECT OLD.id||':dispute-release',id,OLD.id,OLD.id,'held',-OLD.amount-OLD.deposit,OLD.id||':dispute-release' FROM wallets WHERE user_id=OLD.buyer_id AND OLD.amount+OLD.deposit>0;
 INSERT INTO wallet_movements(id,wallet_id,transaction_id,journal_id,bucket,signed_amount,idempotency_key) SELECT OLD.id||':dispute-refund',id,OLD.id,OLD.id,'available',OLD.amount+OLD.deposit,OLD.id||':dispute-refund' FROM wallets WHERE user_id=OLD.buyer_id AND OLD.amount+OLD.deposit>0;
 UPDATE listings SET status='active' WHERE OLD.type<>'service' AND (id=OLD.listing_id OR id=(SELECT offered_listing_id FROM barters WHERE transaction_id=OLD.id));
 DELETE FROM sale_codes WHERE transaction_id=OLD.id;
END;
