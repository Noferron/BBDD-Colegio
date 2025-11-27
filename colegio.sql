-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 27-11-2025 a las 12:07:58
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `colegio`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `alumnos`
--

CREATE TABLE `alumnos` (
  `id_alumnos` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `primer_apellido` varchar(50) NOT NULL,
  `segundo_apellido` varchar(50) DEFAULT NULL,
  `fecha_nacimiento` date NOT NULL,
  `activo` tinyint(4) NOT NULL DEFAULT 1,
  `email` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `alumnos`
--

INSERT INTO `alumnos` (`id_alumnos`, `nombre`, `primer_apellido`, `segundo_apellido`, `fecha_nacimiento`, `activo`, `email`) VALUES
(1, 'Pepe', 'Sanz', 'García', '2000-01-25', 1, 'pepe@ejemplo.com'),
(2, 'Laura', 'Martínez', 'Pérez', '2001-03-12', 1, 'laura.martinez@ejemplo.com'),
(3, 'Carlos', 'Ramírez', 'López', '1999-07-08', 1, 'carlos.ramirez@ejemplo.com'),
(4, 'Ana', 'Gómez', 'Hernández', '2002-11-20', 1, 'ana.gomez@ejemplo.com'),
(5, 'Javier', 'Torres', 'Ruiz', '2000-05-30', 0, 'javier.torres@ejemplo.com'),
(6, 'María', 'Santos', 'Vega', '2001-09-14', 1, 'maria.santos@ejemplo.com'),
(7, 'David', 'Navarro', 'Ortiz', '2015-12-02', 1, 'david.navarro@ejemplo.com'),
(8, 'Elena', 'Flores', 'Castro', '2003-04-18', 1, 'elena.flores@ejemplo.com');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `asignaturas`
--

CREATE TABLE `asignaturas` (
  `id_asignaturas` int(11) NOT NULL,
  `nombre_asignatura` varchar(50) NOT NULL,
  `horas_de_la_asignatura` int(11) DEFAULT NULL CHECK (`horas_de_la_asignatura` >= 0),
  `id_profesor_asignatura` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `asignaturas`
--

INSERT INTO `asignaturas` (`id_asignaturas`, `nombre_asignatura`, `horas_de_la_asignatura`, `id_profesor_asignatura`) VALUES
(1, 'SQL', 300, 1),
(2, 'JavaScript', 200, 2),
(3, 'HTML', 150, 3),
(4, 'CSS', 250, 3),
(5, 'MongoDB', 180, 3),
(6, 'Maquetado', 20, 4);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `matriculas`
--

CREATE TABLE `matriculas` (
  `id_matriculas` int(11) NOT NULL,
  `id_alumnos` int(11) NOT NULL,
  `id_asignaturas` int(11) NOT NULL,
  `nota_final` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `matriculas`
--

INSERT INTO `matriculas` (`id_matriculas`, `id_alumnos`, `id_asignaturas`, `nota_final`) VALUES
(1, 1, 3, 7.40),
(2, 1, 4, 8.00),
(3, 1, 6, 6.50),
(4, 1, 2, 4.50),
(5, 2, 1, 5.30),
(6, 2, 5, 9.20),
(7, 2, 2, 8.65),
(8, 3, 1, 2.00),
(9, 3, 5, 3.50),
(10, 3, 2, 5.35),
(11, 3, 3, 7.80),
(12, 4, 3, 9.75),
(13, 4, 4, 6.25),
(14, 4, 2, 7.45),
(15, 6, 6, 4.50),
(16, 6, 1, 7.55),
(17, 6, 2, 7.90),
(18, 7, 3, 3.50),
(19, 7, 4, 2.50),
(20, 7, 2, 0.00),
(21, 8, 5, 5.50),
(22, 8, 2, 7.50),
(23, 8, 1, 6.45);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `profesores`
--

CREATE TABLE `profesores` (
  `id_profesores` int(11) NOT NULL,
  `nombre_profesor` varchar(50) NOT NULL,
  `telefono` varchar(12) DEFAULT NULL,
  `tipo_contrato` enum('titular','interino','sustituto') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `profesores`
--

INSERT INTO `profesores` (`id_profesores`, `nombre_profesor`, `telefono`, `tipo_contrato`) VALUES
(1, 'Julian', '655221144', 'interino'),
(2, 'Andrea', '622334455', 'titular'),
(3, 'Alberto', '633445566', 'sustituto'),
(4, 'Isabel', '', 'interino'),
(5, 'Manuel', '655667788', 'titular');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `alumnos`
--
ALTER TABLE `alumnos`
  ADD PRIMARY KEY (`id_alumnos`),
  ADD UNIQUE KEY `email` (`email`) USING BTREE;

--
-- Indices de la tabla `asignaturas`
--
ALTER TABLE `asignaturas`
  ADD PRIMARY KEY (`id_asignaturas`),
  ADD KEY `id_profesores_asignatura_fk` (`id_profesor_asignatura`);

--
-- Indices de la tabla `matriculas`
--
ALTER TABLE `matriculas`
  ADD PRIMARY KEY (`id_matriculas`),
  ADD KEY `idx_id_alumnos` (`id_alumnos`),
  ADD KEY `idx_id_asignaturas` (`id_asignaturas`);

--
-- Indices de la tabla `profesores`
--
ALTER TABLE `profesores`
  ADD PRIMARY KEY (`id_profesores`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `alumnos`
--
ALTER TABLE `alumnos`
  MODIFY `id_alumnos` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `asignaturas`
--
ALTER TABLE `asignaturas`
  MODIFY `id_asignaturas` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `matriculas`
--
ALTER TABLE `matriculas`
  MODIFY `id_matriculas` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT de la tabla `profesores`
--
ALTER TABLE `profesores`
  MODIFY `id_profesores` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `asignaturas`
--
ALTER TABLE `asignaturas`
  ADD CONSTRAINT `id_profesores_asignatura_fk` FOREIGN KEY (`id_profesor_asignatura`) REFERENCES `profesores` (`id_profesores`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `matriculas`
--
ALTER TABLE `matriculas`
  ADD CONSTRAINT `fk_id_alumnos` FOREIGN KEY (`id_alumnos`) REFERENCES `alumnos` (`id_alumnos`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_id_asignaturas` FOREIGN KEY (`id_asignaturas`) REFERENCES `asignaturas` (`id_asignaturas`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `id_alumnos_fk` FOREIGN KEY (`id_alumnos`) REFERENCES `alumnos` (`id_alumnos`),
  ADD CONSTRAINT `id_asignaturas_fk` FOREIGN KEY (`id_asignaturas`) REFERENCES `asignaturas` (`id_asignaturas`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
