CREATE TABLE security_limits(scope TEXT NOT NULL, subject TEXT NOT NULL, window_start INTEGER NOT NULL, hits INTEGER NOT NULL, PRIMARY KEY(scope,subject,window_start));
CREATE INDEX security_expiry ON security_limits(window_start);
