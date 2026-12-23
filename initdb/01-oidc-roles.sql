CREATE TABLE employees (
  id         serial PRIMARY KEY,
  name       varchar(100) NOT NULL,
  email      varchar(255) NOT NULL UNIQUE,
  phone      varchar(20),
  sex        char(1) CHECK (sex IN ('M', 'F')),
  birthdate  date
);

INSERT INTO employees (name, email, phone, sex, birthdate) VALUES
  ('Andrei Popescu',   'andrei.popescu@test.ro',   '+40 721 000 001', 'M', '1988-03-14'),
  ('Maria Ionescu',    'maria.ionescu@test.ro',    '+40 721 000 002', 'F', '1992-07-02'),
  ('Vlad Dumitrescu',  'vlad.dumitrescu@test.ro',  '+40 721 000 003', 'M', '1985-11-23'),
  ('Elena Stan',       'elena.stan@test.ro',       '+40 721 000 004', 'F', '1990-01-30'),
  ('Radu Marin',       'radu.marin@test.ro',       '+40 721 000 005', 'M', '1979-09-09'),
  ('Ioana Radu',       'ioana.radu@test.ro',       '+40 721 000 006', 'F', '1995-05-17'),
  ('Mihai Constantin', 'mihai.constantin@test.ro', '+40 721 000 007', 'M', '1983-12-01'),
  ('Ana Preda',        'ana.preda@test.ro',        '+40 721 000 008', 'F', '1997-02-21'),
  ('Cristian Toma',    'cristian.toma@test.ro',    '+40 721 000 009', 'M', '1981-06-06'),
  ('Laura Dinu',       'laura.dinu@test.ro',       '+40 721 000 010', 'F', '1993-10-28');

DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'pgreader') THEN
    CREATE ROLE pgreader LOGIN;
  END IF;
END
$$;

GRANT CONNECT ON DATABASE employees TO pgreader;
GRANT SELECT ON employees TO pgreader;
