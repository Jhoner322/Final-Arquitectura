ALTER TABLE reviews ADD COLUMN created_at TEXT;
CREATE TRIGGER review_date AFTER INSERT ON reviews BEGIN
 UPDATE reviews SET created_at=CURRENT_TIMESTAMP WHERE id=NEW.id;
 INSERT INTO notifications(id,user_id,body) VALUES(lower(hex(randomblob(16))),NEW.target_id,'Recibiste una nueva reseña');
END;
