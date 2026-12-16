CREATE TABLE sale_codes(transaction_id TEXT PRIMARY KEY REFERENCES transactions(id), token_hash TEXT NOT NULL, expires_at TEXT NOT NULL);
CREATE UNIQUE INDEX one_live_sale ON transactions(listing_id) WHERE type='sale' AND status IN ('held','executing','pending_confirmation','disputed','completed');
CREATE TRIGGER sale_hold BEFORE UPDATE OF status ON transactions WHEN OLD.type='sale' AND OLD.status='requested' AND NEW.status='held' BEGIN
 SELECT CASE WHEN NOT EXISTS(SELECT 1 FROM listings WHERE id=OLD.listing_id AND status='active') THEN RAISE(ABORT,'listing unavailable') END;
 SELECT CASE WHEN COALESCE((SELECT balance FROM wallet_balances WHERE wallet_id=(SELECT id FROM wallets WHERE user_id=OLD.buyer_id) AND bucket='available'),0)<OLD.amount THEN RAISE(ABORT,'insufficient balance') END;
 INSERT INTO wallet_movements(id,wallet_id,transaction_id,journal_id,bucket,signed_amount,idempotency_key) SELECT OLD.id||':debit',id,OLD.id,OLD.id,'available',-OLD.amount,OLD.id||':debit' FROM wallets WHERE user_id=OLD.buyer_id;
 INSERT INTO wallet_movements(id,wallet_id,transaction_id,journal_id,bucket,signed_amount,idempotency_key) SELECT OLD.id||':hold',id,OLD.id,OLD.id,'held',OLD.amount,OLD.id||':hold' FROM wallets WHERE user_id=OLD.buyer_id;
 UPDATE listings SET status='reserved' WHERE id=OLD.listing_id;
END;
CREATE TRIGGER sale_complete AFTER UPDATE OF status ON transactions WHEN OLD.type='sale' AND OLD.status='held' AND NEW.status='completed' BEGIN
 INSERT INTO wallet_movements(id,wallet_id,transaction_id,journal_id,bucket,signed_amount,idempotency_key) SELECT OLD.id||':release',id,OLD.id,OLD.id,'held',-OLD.amount,OLD.id||':release' FROM wallets WHERE user_id=OLD.buyer_id;
 INSERT INTO wallet_movements(id,wallet_id,transaction_id,journal_id,bucket,signed_amount,idempotency_key) SELECT OLD.id||':earn',id,OLD.id,OLD.id,'pending',OLD.amount-OLD.commission,OLD.id||':earn' FROM wallets WHERE user_id=OLD.seller_id AND OLD.amount>OLD.commission;
 UPDATE listings SET status='sold' WHERE id=OLD.listing_id;
 DELETE FROM sale_codes WHERE transaction_id=OLD.id;
END;
