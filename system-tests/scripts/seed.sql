-- The region partition the tests use, the same three regions as the web's mock API: Centro and
-- Oblatos in Guadalajara, Zapopan centro in Zapopan. Loading the real one (`load-regions`)
-- downloads INEGI's files, which is the API's own concern and too slow for every run.
INSERT INTO municipality (code, name, geometry) VALUES
  ('14039', 'Guadalajara', ST_GeomFromText('MULTIPOLYGON(((-103.4 20.6, -103.3 20.6, -103.3 20.7, -103.4 20.7, -103.4 20.6)))', 4326)),
  ('14120', 'Zapopan', ST_GeomFromText('MULTIPOLYGON(((-103.5 20.6, -103.4 20.6, -103.4 20.7, -103.5 20.7, -103.5 20.6)))', 4326));
INSERT INTO partition_version (number) VALUES (1);
INSERT INTO region (municipality_code, created_in) VALUES ('14039', 1), ('14039', 1), ('14120', 1);
INSERT INTO region_state (region_id, valid_from, name, population, geometry) VALUES
  (1, 1, 'Centro', 1000, ST_GeomFromText('MULTIPOLYGON(((-103.4 20.6, -103.35 20.6, -103.35 20.7, -103.4 20.7, -103.4 20.6)))', 4326)),
  (2, 1, 'Oblatos', 600, ST_GeomFromText('MULTIPOLYGON(((-103.35 20.6, -103.3 20.6, -103.3 20.7, -103.35 20.7, -103.35 20.6)))', 4326)),
  (3, 1, 'Zapopan centro', 2000, ST_GeomFromText('MULTIPOLYGON(((-103.5 20.6, -103.4 20.6, -103.4 20.7, -103.5 20.7, -103.5 20.6)))', 4326));
