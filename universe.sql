-- Create the database
CREATE DATABASE universe;

-- Connect to the database
\c universe

-- =====================
-- TABLE DEFINITIONS
-- =====================

CREATE TABLE galaxy (
  galaxy_id SERIAL PRIMARY KEY,
  name VARCHAR(100) UNIQUE NOT NULL,
  galaxy_type TEXT NOT NULL,
  age_billion_years NUMERIC NOT NULL,
  has_black_hole BOOLEAN NOT NULL,
  discovered_year INT
);

CREATE TABLE star (
  star_id SERIAL PRIMARY KEY,
  name VARCHAR(100) UNIQUE NOT NULL,
  galaxy_id INT NOT NULL REFERENCES galaxy(galaxy_id),
  temperature_k INT NOT NULL,
  mass_solar NUMERIC,
  is_main_sequence BOOLEAN NOT NULL
);

CREATE TABLE planet (
  planet_id SERIAL PRIMARY KEY,
  name VARCHAR(100) UNIQUE NOT NULL,
  star_id INT NOT NULL REFERENCES star(star_id),
  radius_km INT NOT NULL,
  has_life BOOLEAN NOT NULL,
  orbital_period_days NUMERIC
);

CREATE TABLE moon (
  moon_id SERIAL PRIMARY KEY,
  name VARCHAR(100) UNIQUE NOT NULL,
  planet_id INT NOT NULL REFERENCES planet(planet_id),
  diameter_km INT NOT NULL,
  is_spherical BOOLEAN NOT NULL,
  composition TEXT
);

-- Fifth table
CREATE TABLE comet (
  comet_id SERIAL PRIMARY KEY,
  name VARCHAR(100) UNIQUE NOT NULL,
  period_years INT NOT NULL,
  is_periodic BOOLEAN NOT NULL
);

-- =====================
-- DATA INSERTS
-- =====================

-- Galaxies (6 rows)
INSERT INTO galaxy (name, galaxy_type, age_billion_years, has_black_hole, discovered_year) VALUES
('Milky Way', 'Spiral', 13.6, TRUE, 1610),
('Andromeda', 'Spiral', 10.0, TRUE, 964),
('Triangulum', 'Spiral', 12.0, FALSE, 1654),
('Whirlpool', 'Spiral', 11.5, TRUE, 1773),
('Sombrero', 'Elliptical', 13.0, TRUE, 1781),
('Large Magellanic Cloud', 'Irregular', 13.5, FALSE, 1751);

-- Stars (6 rows)
INSERT INTO star (name, galaxy_id, temperature_k, mass_solar, is_main_sequence) VALUES
('Sun', 1, 5778, 1.0, TRUE),
('Proxima Centauri', 1, 3042, 0.12, TRUE),
('Sirius', 1, 9940, 2.1, TRUE),
('Alpha Andromedae', 2, 13800, 3.6, TRUE),
('Beta Trianguli', 3, 6400, 1.5, TRUE),
('Whirlpool A', 4, 5600, 1.1, TRUE);

-- Planets (12 rows)
INSERT INTO planet (name, star_id, radius_km, has_life, orbital_period_days) VALUES
('Mercury', 1, 2440, FALSE, 88),
('Venus', 1, 6052, FALSE, 225),
('Earth', 1, 6371, TRUE, 365),
('Mars', 1, 3390, FALSE, 687),
('Proxima b', 2, 7150, FALSE, 11.2),
('Sirius b I', 3, 5000, FALSE, 50),
('Sirius b II', 3, 4200, FALSE, 120),
('Andromeda I', 4, 7000, FALSE, 400),
('Andromeda II', 4, 8200, FALSE, 600),
('Triangulum I', 5, 6100, FALSE, 300),
('Triangulum II', 5, 6600, FALSE, 500),
('Whirlpool I', 6, 7400, FALSE, 450);

-- Moons (20 rows)
INSERT INTO moon (name, planet_id, diameter_km, is_spherical, composition) VALUES
('Moon', 3, 3474, TRUE, 'Rocky'),
('Phobos', 4, 22, FALSE, 'Rocky'),
('Deimos', 4, 12, FALSE, 'Rocky'),
('Io', 2, 3643, TRUE, 'Volcanic'),
('Europa', 2, 3122, TRUE, 'Ice'),
('Ganymede', 2, 5268, TRUE, 'Ice'),
('Callisto', 2, 4821, TRUE, 'Ice'),
('Proxima Moon 1', 5, 1500, TRUE, 'Rocky'),
('Proxima Moon 2', 5, 900, FALSE, 'Rocky'),
('Sirius Moon A', 6, 2000, TRUE, 'Ice'),
('Sirius Moon B', 7, 1800, TRUE, 'Rocky'),
('Andromeda Moon 1', 8, 2200, TRUE, 'Ice'),
('Andromeda Moon 2', 9, 2100, TRUE, 'Rocky'),
('Triangulum Moon 1', 10, 1700, TRUE, 'Rocky'),
('Triangulum Moon 2', 11, 1600, TRUE, 'Ice'),
('Whirlpool Moon 1', 12, 2300, TRUE, 'Rocky'),
('Whirlpool Moon 2', 12, 1900, TRUE, 'Ice'),
('Whirlpool Moon 3', 12, 1200, FALSE, 'Rocky'),
('Extra Moon A', 1, 800, FALSE, 'Rocky'),
('Extra Moon B', 1, 600, FALSE, 'Ice');

-- Comets (3 rows)
INSERT INTO comet (name, period_years, is_periodic) VALUES
('Halley', 76, TRUE),
('Hale-Bopp', 2533, TRUE),
('NEOWISE', 6800, FALSE);
