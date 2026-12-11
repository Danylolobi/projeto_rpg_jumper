-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 12/12/2026 às 00:09
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `jumper_rpg`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `herois`
--

CREATE TABLE `herois` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `classe` varchar(50) NOT NULL,
  `raca` enum('Humano','Elfo','Anão','Orc','Mutante','Mago') NOT NULL,
  `nivel` varchar(50) NOT NULL,
  `bio` text NOT NULL,
  `hp_maximo` int(11) NOT NULL,
  `hp_atual` int(11) NOT NULL DEFAULT 0,
  `avatar` varchar(255) DEFAULT 'avatar-atual.jpg',
  `elemento` enum('Fogo','Água','Terra','Ar','Nenhum') DEFAULT NULL,
  `ataque` int(11) NOT NULL DEFAULT 10,
  `defesa` int(11) NOT NULL DEFAULT 10,
  `usuario_id` int(11) DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `herois`
--

INSERT INTO `herois` (`id`, `nome`, `classe`, `raca`, `nivel`, `bio`, `hp_maximo`, `hp_atual`, `avatar`, `elemento`, `ataque`, `defesa`, `usuario_id`, `criado_em`) VALUES
(1, 'ASH', 'FEITICERO', 'Elfo', '75', 'VEIO DE UMA PEQUENA CIDADE CHAMADA PALET E INVOCA CRIATURAS DE TODOS OS TIPOS DESDE FOGO A AGUA .', 150, 150, 'uploads/avatar_1.png', NULL, 26, 16, 1, '2026-11-17 22:22:10'),
(2, 'Jake', 'suporte de cura', 'Elfo', '99', 'jake pode atirar flechas de um raio de ate 100m , as flechas dele tem um poder de cura e tambem tem algumas bombinhas com os mesmo proposito.', 50, 50, 'uploads/avatar_2.webp', NULL, 11, 17, 1, '2026-11-08 22:22:10'),
(4, 'RATAO BOLA BOLA', 'TANQUE', 'Anão', '90', 'COME PRA CARAMBA E NAO TEM FRESCURA COME DE TUDO', 99, 99, 'avatar-atual.jpg', NULL, 23, 16, 1, '2026-10-21 22:22:10'),
(6, 'Jake', 'arqueiro', 'Humano', '4', '', 20, 20, 'avatar-atual.jpg', 'Água', 21, 26, 1, '2026-10-03 22:22:10'),
(7, 'jose pinto', 'guerreiro', 'Mutante', '10', '', 100, 100, 'avatar-atual.jpg', NULL, 20, 13, 1, '2026-09-24 22:22:10'),
(8, 'chupa cabra', 'goat', 'Humano', '9.2333821137485e16', 'chupa tudo que vier pela frente', 100, 100, 'uploads/avatar_8.jpg', NULL, 14, 23, 1, '2026-09-15 22:22:10'),
(9, 'goku', 'saiyajin', 'Mago', '1121', '', 100, 100, 'avatar-atual.jpg', NULL, 24, 21, 1, '2026-09-06 22:22:10'),
(10, 'ç', 'guerreiro', 'Orc', '67', 'ç', 98, 98, 'uploads/avatar_10.jpg', NULL, 21, 16, 1, '2026-08-28 22:22:10'),
(11, 'goku black', 'saiyajin', 'Humano', '100', 'fodastico', 1000, 1000, 'uploads/avatar_11.jpg', NULL, 10, 10, 1, '2026-08-19 22:22:10'),
(12, 'amassar o pato do ander', 'carrasco do ander', 'Orc', '1', 'como tdo dia o toba do ander , ele adorar me dar ele nao se cansa', 1, 1, 'avatar-atual.jpg', NULL, 10, 10, 1, '2026-08-10 22:22:10'),
(13, 'abussador do ander', 'benrijela', 'Anão', '1', 'abusa todo dia do ander com muita forca ele nao aguenta minha berinjela', 1, 1, 'avatar-atual.jpg', NULL, 10, 10, 1, '2026-08-01 22:22:10');

-- --------------------------------------------------------

--
-- Estrutura para tabela `itens`
--

CREATE TABLE `itens` (
  `id` int(11) NOT NULL,
  `heroi_id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `tipo` enum('Arma','Armadura','Acessório','Poção') NOT NULL,
  `bonus_ataque` int(11) NOT NULL DEFAULT 0,
  `bonus_defesa` int(11) NOT NULL DEFAULT 0,
  `quantidade` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `itens`
--

INSERT INTO `itens` (`id`, `heroi_id`, `nome`, `tipo`, `bonus_ataque`, `bonus_defesa`, `quantidade`) VALUES
(1, 1, 'Espada Longa', 'Arma', 15, 0, 1),
(2, 1, 'Escudo de Ferro', 'Armadura', 0, 10, 1),
(3, 1, 'Poçâo de Vida', 'Poção', 0, 0, 3),
(4, 1, 'kunai', 'Arma', 2, 0, 3),
(5, 9, 'Bastão mágico', 'Arma', 1000, 20, 1),
(6, 8, 'alargador de mandibula', 'Acessório', 500, 500, 1),
(7, 11, 'foice do desespero', 'Arma', 1293490, 12323, 1),
(8, 11, 'espada de ki', 'Acessório', 5670, 100000, 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `nick` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `senha_hash` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `usuarios`
--

INSERT INTO `usuarios` (`id`, `nome`, `nick`, `email`, `senha_hash`) VALUES
(1, 'Danilo', 'Lobinhogamer123', 'dleitefracasso@gmail.com', '$2y$10$2OU87CtBCD1760UkDQsfHO/SQnK88wDvvvMIrmPhcDGHmPSH1HZ7S'),
(2, 'jeferson', 'peidodejacare', 'leitefracasso@gmail.com', '$2y$10$6cs3dwETtX/oFVEySIHzHOMsixRVbtBqhZ/JUdRS8ecIn9B7qnPZC');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `herois`
--
ALTER TABLE `herois`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `itens`
--
ALTER TABLE `itens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `heroi_id` (`heroi_id`);

--
-- Índices de tabela `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `herois`
--
ALTER TABLE `herois`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT de tabela `itens`
--
ALTER TABLE `itens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de tabela `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `herois`
--
ALTER TABLE `herois`
  ADD CONSTRAINT `herois_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`);

--
-- Restrições para tabelas `itens`
--
ALTER TABLE `itens`
  ADD CONSTRAINT `itens_ibfk_1` FOREIGN KEY (`heroi_id`) REFERENCES `herois` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
