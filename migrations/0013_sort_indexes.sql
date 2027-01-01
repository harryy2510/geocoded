-- Default list sorts (ORDER BY name, rowid) had no binary-collation index, so every
-- page scanned and sorted the whole table. These let SQLite walk the index instead.
CREATE INDEX IF NOT EXISTS idx_countries_sort_name ON countries(name);
CREATE INDEX IF NOT EXISTS idx_states_sort_name ON states(name);
CREATE INDEX IF NOT EXISTS idx_cities_sort_name ON cities(name);
CREATE INDEX IF NOT EXISTS idx_airlines_sort_name ON airlines(name);
CREATE INDEX IF NOT EXISTS idx_airports_sort_name ON airports(name);
CREATE INDEX IF NOT EXISTS idx_ports_sort_name ON ports(name);
CREATE INDEX IF NOT EXISTS idx_border_crossings_sort_name ON border_crossings(name);
CREATE INDEX IF NOT EXISTS idx_languages_sort_reference_name ON languages(reference_name);
CREATE INDEX IF NOT EXISTS idx_country_migration_sort_country_name ON country_migration(country_name);
