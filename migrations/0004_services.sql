CREATE UNIQUE INDEX unique_service_booking ON bookings(session_id,transaction_id);
CREATE TRIGGER service_hold BEFORE UPDATE OF status ON transactions WHEN OLD.type='service' AND OLD.status='requested' AND NEW.status='held' BEGIN
 SELECT CASE WHEN NOT EXISTS(SELECT 1 FROM bookings b JOIN sessions s ON s.id=b.session_id JOIN listings l ON l.id=s.listing_id WHERE b.transaction_id=OLD.id AND l.id=OLD.listing_id AND l.status='active' AND julianday(s.starts_at)>julianday('now') AND s.capacity>(SELECT count(*) FROM bookings b2 JOIN transactions t ON t.id=b2.transaction_id WHERE b2.session_id=s.id AND t.status IN ('held','executing','completed','disputed'))) THEN RAISE(ABORT,'session unavailable') END;
 SELECT CASE WHEN COALESCE((SELECT balance FROM wallet_balances WHERE wallet_id=(SELECT id FROM wallets WHERE user_id=OLD.buyer_id) AND bucket='available'),0)<OLD.amount THEN RAISE(ABORT,'insufficient balance') END;
 INSERT INTO wallet_movements(id,wallet_id,transaction_id,journal_id,bucket,signed_amount,idempotency_key) SELECT OLD.id||':debit',id,OLD.id,OLD.id,'available',-OLD.amount,OLD.id||':debit' FROM wallets WHERE user_id=OLD.buyer_id AND OLD.amount>0;
 INSERT INTO wallet_movements(id,wallet_id,transaction_id,journal_id,bucket,signed_amount,idempotency_key) SELECT OLD.id||':hold',id,OLD.id,OLD.id,'held',OLD.amount,OLD.id||':hold' FROM wallets WHERE user_id=OLD.buyer_id AND OLD.amount>0;
 UPDATE bookings SET status='confirmed' WHERE transaction_id=OLD.id;
END;
CREATE TRIGGER service_complete AFTER UPDATE OF status ON transactions WHEN OLD.type='service' AND OLD.status='held' AND NEW.status='completed' BEGIN
 INSERT INTO wallet_movements(id,wallet_id,transaction_id,journal_id,bucket,signed_amount,idempotency_key) SELECT OLD.id||':release',id,OLD.id,OLD.id,'held',-OLD.amount,OLD.id||':release' FROM wallets WHERE user_id=OLD.buyer_id AND OLD.amount>0;
 INSERT INTO wallet_movements(id,wallet_id,transaction_id,journal_id,bucket,signed_amount,idempotency_key) SELECT OLD.id||':earn',id,OLD.id,OLD.id,'pending',OLD.amount-OLD.commission,OLD.id||':earn' FROM wallets WHERE user_id=OLD.seller_id AND OLD.amount>OLD.commission;
 UPDATE bookings SET status='completed' WHERE transaction_id=OLD.id;
 DELETE FROM sale_codes WHERE transaction_id=OLD.id;
END;
