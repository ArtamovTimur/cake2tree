-- phpMyAdmin SQL Dump
-- version 4.8.5
-- https://www.phpmyadmin.net/
--
-- Хост: localhost
-- Время создания: Янв 11 2026 г., 18:43
-- Версия сервера: 5.6.51-log
-- Версия PHP: 5.6.40

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `cake`
--

-- --------------------------------------------------------

--
-- Структура таблицы `utm_data`
--

CREATE TABLE `utm_data` (
  `id` int(11) NOT NULL,
  `source` varchar(255) NOT NULL,
  `medium` varchar(255) NOT NULL,
  `campaign` varchar(255) NOT NULL,
  `content` varchar(255) DEFAULT NULL,
  `term` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Дамп данных таблицы `utm_data`
--

INSERT INTO `utm_data` (`id`, `source`, `medium`, `campaign`, `content`, `term`) VALUES
(1, 'google', 'cpc', 'summer', 'banner', 'video'),
(2, 'google', 'cpc', 'winter', 'delta', NULL),
(3, 'yandex', 'cpc', 'winter', NULL, NULL),
(4, 'Meta', 'cpc', 'summer', 'ad', 'text');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `utm_data`
--
ALTER TABLE `utm_data`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `utm_data`
--
ALTER TABLE `utm_data`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
