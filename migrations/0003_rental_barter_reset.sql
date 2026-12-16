ALTER TABLE listings ADD COLUMN deposit INTEGER NOT NULL DEFAULT 0 CHECK(deposit>=0);
CREATE TABLE password_resets(user_id TEXT PRIMARY KEY REFERENCES users(id),token_hash TEXT NOT NULL,expires_at TEXT NOT NULL);
CREATE TRIGGER exchange_hold BEFORE UPDATE OF status ON transactions WHEN OLD.type IN ('rental','barter') AND OLD.status='requested' AND NEW.status='held' BEGIN
 SELECT CASE WHEN NOT EXISTS(SELECT 1 FROM listings WHERE id=OLD.listing_id AND status='active') THEN RAISE(ABORT,'unavailable') END;
 SELECT CASE WHEN OLD.type='barter' AND NOT EXISTS(SELECT 1 FROM barters b JOIN listings l ON l.id=b.offered_listing_id WHERE b.transaction_id=OLD.id AND l.owner_id=OLD.buyer_id AND l.status='active') THEN RAISE(ABORT,'unavailable exchange') END;
 SELECT CASE WHEN COALESCE((SELECT balance FROM wallet_balances WHERE wallet_id=(SELECT id FROM wallets WHERE user_id=OLD.buyer_id) AND bucket='available'),0)<OLD.amount+OLD.deposit THEN RAISE(ABORT,'insufficient balance') END;
 INSERT INTO wallet_movements(id,wallet_id,transaction_id,journal_id,bucket,signed_amount,idempotency_key) SELECT OLD.id||':debit',id,OLD.id,OLD.id,'available',-OLD.amount-OLD.deposit,OLD.id||':debit' FROM wallets WHERE user_id=OLD.buyer_id AND OLD.amount+OLD.deposit>0;
 INSERT INTO wallet_movements(id,wallet_id,transaction_id,journal_id,bucket,signed_amount,idempotency_key) SELECT OLD.id||':hold',id,OLD.id,OLD.id,'held',OLD.amount+OLD.deposit,OLD.id||':hold' FROM wallets WHERE user_id=OLD.buyer_id AND OLD.amount+OLD.deposit>0;
 UPDATE listings SET status='reserved' WHERE id=OLD.listing_id OR id=(SELECT offered_listing_id FROM barters WHERE transaction_id=OLD.id);
END;
CREATE TRIGGER exchange_complete AFTER UPDATE OF status ON transactions WHEN OLD.type IN ('rental','barter') AND OLD.status IN ('held','executing') AND NEW.status='completed' BEGIN
 INSERT INTO wallet_movements(id,wallet_id,transaction_id,journal_id,bucket,signed_amount,idempotency_key) SELECT OLD.id||':release',id,OLD.id,OLD.id,'held',-OLD.amount-OLD.deposit,OLD.id||':release' FROM wallets WHERE user_id=OLD.buyer_id AND OLD.amount+OLD.deposit>0;
 INSERT INTO wallet_movements(id,wallet_id,transaction_id,journal_id,bucket,signed_amount,idempotency_key) SELECT OLD.id||':refund',id,OLD.id,OLD.id,'available',OLD.deposit,OLD.id||':refund' FROM wallets WHERE user_id=OLD.buyer_id AND OLD.deposit>0;
 INSERT INTO wallet_movements(id,wallet_id,transaction_id,journal_id,bucket,signed_amount,idempotency_key) SELECT OLD.id||':earn',id,OLD.id,OLD.id,'pending',OLD.amount-OLD.commission,OLD.id||':earn' FROM wallets WHERE user_id=OLD.seller_id AND OLD.amount>OLD.commission;
 UPDATE listings SET status=CASE WHEN OLD.type='rental' THEN 'active' ELSE 'sold' END WHERE id=OLD.listing_id OR id=(SELECT offered_listing_id FROM barters WHERE transaction_id=OLD.id);
 UPDATE rentals SET returned_at=NEW.completed_at WHERE transaction_id=OLD.id;
 DELETE FROM sale_codes WHERE transaction_id=OLD.id;
END;
CREATE TRIGGER reset_sessions AFTER UPDATE OF password_hash ON users BEGIN DELETE FROM auth_sessions WHERE user_id=NEW.id; DELETE FROM password_resets WHERE user_id=NEW.id; END;
CREATE TRIGGER rental_start AFTER UPDATE OF status ON transactions WHEN OLD.type='rental' AND OLD.status='held' AND NEW.status='executing' BEGIN DELETE FROM sale_codes WHERE transaction_id=OLD.id; END;
