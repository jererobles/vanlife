-- idempotent schema for the vanlife D1 database
CREATE TABLE IF NOT EXISTS points (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  ts INTEGER NOT NULL UNIQUE,   -- unix seconds (unique = free dedupe on retries)
  lat REAL NOT NULL,
  lon REAL NOT NULL,
  elevation_m REAL,
  temp_c REAL,
  feels_c REAL,
  humidity REAL,
  wind_kmh REAL,
  weather_code INTEGER,         -- WMO weather code
  speed_kmh REAL,
  battery REAL,                 -- 0-100
  created_at INTEGER NOT NULL DEFAULT (unixepoch())
);

-- iCloud album listing (with signed asset URLs), refreshed by the cron
CREATE TABLE IF NOT EXISTS album_cache (
  key TEXT PRIMARY KEY,
  value TEXT NOT NULL,
  updated_at INTEGER NOT NULL
);

-- photo thumbnails copied out of iCloud so viewers never wait on it
CREATE TABLE IF NOT EXISTS photo_thumbs (
  guid TEXT PRIMARY KEY,
  checksum TEXT NOT NULL,       -- iCloud derivative checksum: re-copy if the photo changes
  type TEXT NOT NULL,
  data BLOB NOT NULL
);
