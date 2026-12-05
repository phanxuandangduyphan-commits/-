CREATE TABLE IF NOT EXISTS keys(
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  key_hash TEXT NOT NULL UNIQUE,      -- HMAC-SHA256(PEPPER, key). Không lưu key gốc
  key_hint TEXT,                      -- 4 ký tự cuối để admin nhận diện
  label TEXT NOT NULL DEFAULT '',
  duration_days INTEGER NOT NULL DEFAULT 30,   -- 0 = vĩnh viễn
  max_devices INTEGER NOT NULL DEFAULT 1,
  created_at INTEGER NOT NULL,
  activated_at INTEGER,
  expires_at INTEGER,                 -- NULL + đã kích hoạt = vĩnh viễn
  revoked INTEGER NOT NULL DEFAULT 0
);
CREATE TABLE IF NOT EXISTS devices(
  key_id INTEGER NOT NULL, device_hash TEXT NOT NULL, first_seen INTEGER NOT NULL,
  PRIMARY KEY(key_id,device_hash)
);
CREATE TABLE IF NOT EXISTS rate(k TEXT PRIMARY KEY, n INTEGER NOT NULL, reset_at INTEGER NOT NULL);
CREATE TABLE IF NOT EXISTS settings(k TEXT PRIMARY KEY, v TEXT NOT NULL);


-- ===== SCAN RƯƠNG / TÚI =====
CREATE TABLE IF NOT EXISTS scan_rooms(
  room_id TEXT PRIMARY KEY, unique_id TEXT, nickname TEXT, avatar TEXT, title TEXT,
  viewers INTEGER NOT NULL DEFAULT 0, is_live INTEGER NOT NULL DEFAULT 1, last_seen INTEGER NOT NULL, link TEXT
);
CREATE TABLE IF NOT EXISTS scan_det(
  id INTEGER PRIMARY KEY AUTOINCREMENT, room_id TEXT, unique_id TEXT, nickname TEXT, avatar TEXT,
  kind TEXT NOT NULL, coins INTEGER NOT NULL, winners INTEGER NOT NULL DEFAULT 0, ratio REAL NOT NULL DEFAULT 0,
  level INTEGER, open_ts INTEGER NOT NULL, detected_at INTEGER NOT NULL, link TEXT, notified INTEGER NOT NULL DEFAULT 0
);
CREATE INDEX IF NOT EXISTS idx_scan_det_time ON scan_det(detected_at);
CREATE TABLE IF NOT EXISTS scan_logs(id INTEGER PRIMARY KEY AUTOINCREMENT, ts INTEGER NOT NULL, level TEXT NOT NULL, msg TEXT NOT NULL);
