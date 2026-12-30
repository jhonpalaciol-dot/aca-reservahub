CREATE TABLE usuarios (
  id SERIAL PRIMARY KEY,
  nombre VARCHAR(120) NOT NULL,
  correo VARCHAR(150) UNIQUE NOT NULL
);

CREATE TABLE servicios (
  id SERIAL PRIMARY KEY,
  nombre VARCHAR(120) NOT NULL,
  precio NUMERIC(10,2) NOT NULL
);

CREATE TABLE reservas (
  id SERIAL PRIMARY KEY,
  usuario_id INT REFERENCES usuarios(id),
  servicio_id INT REFERENCES servicios(id),
  fecha VARCHAR(30) NOT NULL,
  estado VARCHAR(30) DEFAULT 'confirmada'
);