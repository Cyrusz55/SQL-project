create database lux;

create schema africa;

set search_path to africa;

CREATE TABLE africa_development_data (
  id SERIAL PRIMARY KEY,
  country_name TEXT,
  region TEXT,
  indicator_name TEXT,
  unit TEXT,
  year INT,
  value NUMERIC,
  indicator_category TEXT
);

INSERT INTO africa_development_data (id, country_name, region, indicator_name, unit, year, value, indicator_category) VALUES
(1, 'Kenya', 'Eastern Africa', 'GDP (current US$)', 'US dollars', 2020, 94.99, 'Economy'),
(2, 'Kenya', 'Eastern Africa', 'GDP (current US$)', 'US dollars', 2021, 83.16, 'Economy'),
(3, 'Kenya', 'Eastern Africa', 'GDP (current US$)', 'US dollars', 2022, 83.84, 'Economy'),
(4, 'Kenya', 'Eastern Africa', 'GDP (current US$)', 'US dollars', 2023, 84.41, 'Economy'),
(5, 'Kenya', 'Eastern Africa', 'GDP (current US$)', 'US dollars', 2024, 57.66, 'Economy'),
(6, 'Kenya', 'Eastern Africa', 'GDP (current US$)', 'US dollars', 2025, 54.43, 'Economy'),
(7, 'Kenya', 'Eastern Africa', 'Literacy Rate (% of adults)', 'Percent', 2020, 62.61, 'Education'),
(8, 'Kenya', 'Eastern Africa', 'Literacy Rate (% of adults)', 'Percent', 2021, 54.04, 'Education'),
(9, 'Kenya', 'Eastern Africa', 'Literacy Rate (% of adults)', 'Percent', 2022, 40.3, 'Education'),
(10, 'Kenya', 'Eastern Africa', 'Literacy Rate (% of adults)', 'Percent', 2023, 55.68, 'Education'),
(11, 'Kenya', 'Eastern Africa', 'Literacy Rate (% of adults)', 'Percent', 2024, 42.72, 'Education'),
(12, 'Kenya', 'Eastern Africa', 'Literacy Rate (% of adults)', 'Percent', 2025, 94.84, 'Education'),
(13, 'Kenya', 'Eastern Africa', 'Life Expectancy at Birth', 'Years', 2020, 43.23, 'Health'),
(14, 'Kenya', 'Eastern Africa', 'Life Expectancy at Birth', 'Years', 2021, 59.84, 'Health'),
(15, 'Kenya', 'Eastern Africa', 'Life Expectancy at Birth', 'Years', 2022, 72.34, 'Health'),
(16, 'Kenya', 'Eastern Africa', 'Life Expectancy at Birth', 'Years', 2023, 44.51, 'Health'),
(17, 'Kenya', 'Eastern Africa', 'Life Expectancy at Birth', 'Years', 2024, 86.82, 'Health'),
(18, 'Kenya', 'Eastern Africa', 'Life Expectancy at Birth', 'Years', 2025, 40.27, 'Health'),
(19, 'Kenya', 'Eastern Africa', 'Internet Access (% of population)', 'Percent', 2020, 91.47, 'Technology'),
(20, 'Kenya', 'Eastern Africa', 'Internet Access (% of population)', 'Percent', 2021, 41.91, 'Technology'),
(21, 'Kenya', 'Eastern Africa', 'Internet Access (% of population)', 'Percent', 2022, 41.2, 'Technology'),
(22, 'Kenya', 'Eastern Africa', 'Internet Access (% of population)', 'Percent', 2023, 44.01, 'Technology'),
(23, 'Kenya', 'Eastern Africa', 'Internet Access (% of population)', 'Percent', 2024, 87.59, 'Technology'),
(24, 'Kenya', 'Eastern Africa', 'Internet Access (% of population)', 'Percent', 2025, 58.7, 'Technology'),
(25, 'Kenya', 'Eastern Africa', 'Reproductive Health Index', 'Index', 2020, 41.28, 'Health'),
(26, 'Kenya', 'Eastern Africa', 'Reproductive Health Index', 'Index', 2021, 73.86, 'Health'),
(27, 'Kenya', 'Eastern Africa', 'Reproductive Health Index', 'Index', 2022, 69.61, 'Health'),
(28, 'Kenya', 'Eastern Africa', 'Reproductive Health Index', 'Index', 2023, 68.52, 'Health'),
(29, 'Kenya', 'Eastern Africa', 'Reproductive Health Index', 'Index', 2024, 65.98, 'Health'),
(30, 'Kenya', 'Eastern Africa', 'Reproductive Health Index', 'Index', 2025, 40.4, 'Health'),
(31, 'Nigeria', 'Western Africa', 'GDP (current US$)', 'US dollars', 2020, 86.62, 'Economy'),
(32, 'Nigeria', 'Western Africa', 'GDP (current US$)', 'US dollars', 2021, 90.7, 'Economy'),
(33, 'Nigeria', 'Western Africa', 'GDP (current US$)', 'US dollars', 2022, 45.02, 'Economy'),
(34, 'Nigeria', 'Western Africa', 'GDP (current US$)', 'US dollars', 2023, 67.57, 'Economy'),
(35, 'Nigeria', 'Western Africa', 'GDP (current US$)', 'US dollars', 2024, 65.88, 'Economy'),
(36, 'Nigeria', 'Western Africa', 'GDP (current US$)', 'US dollars', 2025, 52.7, 'Economy'),
(37, 'Nigeria', 'Western Africa', 'Literacy Rate (% of adults)', 'Percent', 2020, 49.88, 'Education'),
(38, 'Nigeria', 'Western Africa', 'Literacy Rate (% of adults)', 'Percent', 2021, 72.44, 'Education'),
(39, 'Nigeria', 'Western Africa', 'Literacy Rate (% of adults)', 'Percent', 2022, 50.06, 'Education'),
(40, 'Nigeria', 'Western Africa', 'Literacy Rate (% of adults)', 'Percent', 2023, 89.17, 'Education'),
(41, 'Nigeria', 'Western Africa', 'Literacy Rate (% of adults)', 'Percent', 2024, 89.91, 'Education'),
(42, 'Nigeria', 'Western Africa', 'Literacy Rate (% of adults)', 'Percent', 2025, 92.58, 'Education'),
(43, 'Nigeria', 'Western Africa', 'Life Expectancy at Birth', 'Years', 2020, 73.63, 'Health'),
(44, 'Nigeria', 'Western Africa', 'Life Expectancy at Birth', 'Years', 2021, 89.75, 'Health'),
(45, 'Nigeria', 'Western Africa', 'Life Expectancy at Birth', 'Years', 2022, 68.05, 'Health'),
(46, 'Nigeria', 'Western Africa', 'Life Expectancy at Birth', 'Years', 2023, 85.71, 'Health'),
(47, 'Nigeria', 'Western Africa', 'Life Expectancy at Birth', 'Years', 2024, 58.74, 'Health'),
(48, 'Nigeria', 'Western Africa', 'Life Expectancy at Birth', 'Years', 2025, 40.41, 'Health'),
(49, 'Nigeria', 'Western Africa', 'Internet Access (% of population)', 'Percent', 2020, 62.22, 'Technology'),
(50, 'Nigeria', 'Western Africa', 'Internet Access (% of population)', 'Percent', 2021, 79.18, 'Technology'),
(51, 'Nigeria', 'Western Africa', 'Internet Access (% of population)', 'Percent', 2022, 79.48, 'Technology'),
(52, 'Nigeria', 'Western Africa', 'Internet Access (% of population)', 'Percent', 2023, 67.5, 'Technology'),
(53, 'Nigeria', 'Western Africa', 'Internet Access (% of population)', 'Percent', 2024, 67.02, 'Technology'),
(54, 'Nigeria', 'Western Africa', 'Internet Access (% of population)', 'Percent', 2025, 77.92, 'Technology'),
(55, 'Nigeria', 'Western Africa', 'Reproductive Health Index', 'Index', 2020, 59.0, 'Health'),
(56, 'Nigeria', 'Western Africa', 'Reproductive Health Index', 'Index', 2021, 64.4, 'Health'),
(57, 'Nigeria', 'Western Africa', 'Reproductive Health Index', 'Index', 2022, 54.37, 'Health'),
(58, 'Nigeria', 'Western Africa', 'Reproductive Health Index', 'Index', 2023, 47.57, 'Health'),
(59, 'Nigeria', 'Western Africa', 'Reproductive Health Index', 'Index', 2024, 64.27, 'Health'),
(60, 'Nigeria', 'Western Africa', 'Reproductive Health Index', 'Index', 2025, 56.72, 'Health'),
(61, 'Egypt', 'Northern Africa', 'GDP (current US$)', 'US dollars', 2020, 65.71, 'Economy'),
(62, 'Egypt', 'Northern Africa', 'GDP (current US$)', 'US dollars', 2021, 41.29, 'Economy'),
(63, 'Egypt', 'Northern Africa', 'GDP (current US$)', 'US dollars', 2022, 83.78, 'Economy'),
(64, 'Egypt', 'Northern Africa', 'GDP (current US$)', 'US dollars', 2023, 53.22, 'Economy'),
(65, 'Egypt', 'Northern Africa', 'GDP (current US$)', 'US dollars', 2024, 56.51, 'Economy'),
(66, 'Egypt', 'Northern Africa', 'GDP (current US$)', 'US dollars', 2025, 80.55, 'Economy'),
(67, 'Egypt', 'Northern Africa', 'Literacy Rate (% of adults)', 'Percent', 2020, 61.33, 'Education'),
(68, 'Egypt', 'Northern Africa', 'Literacy Rate (% of adults)', 'Percent', 2021, 82.85, 'Education'),
(69, 'Egypt', 'Northern Africa', 'Literacy Rate (% of adults)', 'Percent', 2022, 72.05, 'Education'),
(70, 'Egypt', 'Northern Africa', 'Literacy Rate (% of adults)', 'Percent', 2023, 71.52, 'Education'),
(71, 'Egypt', 'Northern Africa', 'Literacy Rate (% of adults)', 'Percent', 2024, 58.44, 'Education'),
(72, 'Egypt', 'Northern Africa', 'Literacy Rate (% of adults)', 'Percent', 2025, 53.14, 'Education'),
(73, 'Egypt', 'Northern Africa', 'Life Expectancy at Birth', 'Years', 2020, 75.34, 'Health'),
(74, 'Egypt', 'Northern Africa', 'Life Expectancy at Birth', 'Years', 2021, 88.23, 'Health'),
(75, 'Egypt', 'Northern Africa', 'Life Expectancy at Birth', 'Years', 2022, 41.31, 'Health'),
(76, 'Egypt', 'Northern Africa', 'Life Expectancy at Birth', 'Years', 2023, 55.6, 'Health'),
(77, 'Egypt', 'Northern Africa', 'Life Expectancy at Birth', 'Years', 2024, 60.64, 'Health'),
(78, 'Egypt', 'Northern Africa', 'Life Expectancy at Birth', 'Years', 2025, 84.7, 'Health'),
(79, 'Egypt', 'Northern Africa', 'Internet Access (% of population)', 'Percent', 2020, 71.06, 'Technology'),
(80, 'Egypt', 'Northern Africa', 'Internet Access (% of population)', 'Percent', 2021, 85.76, 'Technology'),
(81, 'Egypt', 'Northern Africa', 'Internet Access (% of population)', 'Percent', 2022, 66.56, 'Technology'),
(82, 'Egypt', 'Northern Africa', 'Internet Access (% of population)', 'Percent', 2023, 57.05, 'Technology'),
(83, 'Egypt', 'Northern Africa', 'Internet Access (% of population)', 'Percent', 2024, 46.31, 'Technology'),
(84, 'Egypt', 'Northern Africa', 'Internet Access (% of population)', 'Percent', 2025, 50.38, 'Technology'),
(85, 'Egypt', 'Northern Africa', 'Reproductive Health Index', 'Index', 2020, 48.85, 'Health'),
(86, 'Egypt', 'Northern Africa', 'Reproductive Health Index', 'Index', 2021, 73.01, 'Health'),
(87, 'Egypt', 'Northern Africa', 'Reproductive Health Index', 'Index', 2022, 69.92, 'Health'),
(88, 'Egypt', 'Northern Africa', 'Reproductive Health Index', 'Index', 2023, 41.2, 'Health'),
(89, 'Egypt', 'Northern Africa', 'Reproductive Health Index', 'Index', 2024, 46.74, 'Health'),
(90, 'Egypt', 'Northern Africa', 'Reproductive Health Index', 'Index', 2025, 91.08, 'Health'),
(91, 'South Africa', 'Southern Africa', 'GDP (current US$)', 'US dollars', 2020, 56.28, 'Economy'),
(92, 'South Africa', 'Southern Africa', 'GDP (current US$)', 'US dollars', 2021, 88.49, 'Economy'),
(93, 'South Africa', 'Southern Africa', 'GDP (current US$)', 'US dollars', 2022, 70.27, 'Economy'),
(94, 'South Africa', 'Southern Africa', 'GDP (current US$)', 'US dollars', 2023, 80.6, 'Economy'),
(95, 'South Africa', 'Southern Africa', 'GDP (current US$)', 'US dollars', 2024, 67.78, 'Economy'),
(96, 'South Africa', 'Southern Africa', 'GDP (current US$)', 'US dollars', 2025, 83.05, 'Economy'),
(97, 'South Africa', 'Southern Africa', 'Literacy Rate (% of adults)', 'Percent', 2020, 58.32, 'Education'),
(98, 'South Africa', 'Southern Africa', 'Literacy Rate (% of adults)', 'Percent', 2021, 51.0, 'Education'),
(99, 'South Africa', 'Southern Africa', 'Literacy Rate (% of adults)', 'Percent', 2022, 67.47, 'Education'),
(100, 'South Africa', 'Southern Africa', 'Literacy Rate (% of adults)', 'Percent', 2023, 81.22, 'Education'),
(101, 'South Africa', 'Southern Africa', 'Literacy Rate (% of adults)', 'Percent', 2024, 40.13, 'Education'),
(102, 'South Africa', 'Southern Africa', 'Literacy Rate (% of adults)', 'Percent', 2025, 59.58, 'Education'),
(103, 'South Africa', 'Southern Africa', 'Life Expectancy at Birth', 'Years', 2020, 84.23, 'Health'),
(104, 'South Africa', 'Southern Africa', 'Life Expectancy at Birth', 'Years', 2021, 89.52, 'Health'),
(105, 'South Africa', 'Southern Africa', 'Life Expectancy at Birth', 'Years', 2022, 46.18, 'Health'),
(106, 'South Africa', 'Southern Africa', 'Life Expectancy at Birth', 'Years', 2023, 68.3, 'Health'),
(107, 'South Africa', 'Southern Africa', 'Life Expectancy at Birth', 'Years', 2024, 89.74, 'Health'),
(108, 'South Africa', 'Southern Africa', 'Life Expectancy at Birth', 'Years', 2025, 81.59, 'Health'),
(109, 'South Africa', 'Southern Africa', 'Internet Access (% of population)', 'Percent', 2020, 49.32, 'Technology'),
(110, 'South Africa', 'Southern Africa', 'Internet Access (% of population)', 'Percent', 2021, 83.61, 'Technology'),
(111, 'South Africa', 'Southern Africa', 'Internet Access (% of population)', 'Percent', 2022, 89.01, 'Technology'),
(112, 'South Africa', 'Southern Africa', 'Internet Access (% of population)', 'Percent', 2023, 52.81, 'Technology'),
(113, 'South Africa', 'Southern Africa', 'Internet Access (% of population)', 'Percent', 2024, 93.59, 'Technology'),
(114, 'South Africa', 'Southern Africa', 'Internet Access (% of population)', 'Percent', 2025, 43.4, 'Technology'),
(115, 'South Africa', 'Southern Africa', 'Reproductive Health Index', 'Index', 2020, 81.16, 'Health'),
(116, 'South Africa', 'Southern Africa', 'Reproductive Health Index', 'Index', 2021, 72.06, 'Health'),
(117, 'South Africa', 'Southern Africa', 'Reproductive Health Index', 'Index', 2022, 77.03, 'Health'),
(118, 'South Africa', 'Southern Africa', 'Reproductive Health Index', 'Index', 2023, 60.15, 'Health'),
(119, 'South Africa', 'Southern Africa', 'Reproductive Health Index', 'Index', 2024, 72.2, 'Health'),
(120, 'South Africa', 'Southern Africa', 'Reproductive Health Index', 'Index', 2025, 78.82, 'Health'),
(121, 'Ghana', 'Western Africa', 'GDP (current US$)', 'US dollars', 2020, 54.65, 'Economy'),
(122, 'Ghana', 'Western Africa', 'GDP (current US$)', 'US dollars', 2021, 76.09, 'Economy'),
(123, 'Ghana', 'Western Africa', 'GDP (current US$)', 'US dollars', 2022, 85.34, 'Economy'),
(124, 'Ghana', 'Western Africa', 'GDP (current US$)', 'US dollars', 2023, 52.35, 'Economy'),
(125, 'Ghana', 'Western Africa', 'GDP (current US$)', 'US dollars', 2024, 66.53, 'Economy'),
(126, 'Ghana', 'Western Africa', 'GDP (current US$)', 'US dollars', 2025, 69.54, 'Economy'),
(127, 'Ghana', 'Western Africa', 'Literacy Rate (% of adults)', 'Percent', 2020, 52.16, 'Education'),
(128, 'Ghana', 'Western Africa', 'Literacy Rate (% of adults)', 'Percent', 2021, 66.51, 'Education'),
(129, 'Ghana', 'Western Africa', 'Literacy Rate (% of adults)', 'Percent', 2022, 42.85, 'Education'),
(130, 'Ghana', 'Western Africa', 'Literacy Rate (% of adults)', 'Percent', 2023, 86.43, 'Education'),
(131, 'Ghana', 'Western Africa', 'Literacy Rate (% of adults)', 'Percent', 2024, 50.69, 'Education'),
(132, 'Ghana', 'Western Africa', 'Literacy Rate (% of adults)', 'Percent', 2025, 80.73, 'Education'),
(133, 'Ghana', 'Western Africa', 'Life Expectancy at Birth', 'Years', 2020, 91.44, 'Health'),
(134, 'Ghana', 'Western Africa', 'Life Expectancy at Birth', 'Years', 2021, 46.39, 'Health'),
(135, 'Ghana', 'Western Africa', 'Life Expectancy at Birth', 'Years', 2022, 58.37, 'Health'),
(136, 'Ghana', 'Western Africa', 'Life Expectancy at Birth', 'Years', 2023, 49.46, 'Health'),
(137, 'Ghana', 'Western Africa', 'Life Expectancy at Birth', 'Years', 2024, 81.63, 'Health'),
(138, 'Ghana', 'Western Africa', 'Life Expectancy at Birth', 'Years', 2025, 60.17, 'Health'),
(139, 'Ghana', 'Western Africa', 'Internet Access (% of population)', 'Percent', 2020, 90.96, 'Technology'),
(140, 'Ghana', 'Western Africa', 'Internet Access (% of population)', 'Percent', 2021, 51.43, 'Technology'),
(141, 'Ghana', 'Western Africa', 'Internet Access (% of population)', 'Percent', 2022, 49.65, 'Technology'),
(142, 'Ghana', 'Western Africa', 'Internet Access (% of population)', 'Percent', 2023, 47.06, 'Technology'),
(143, 'Ghana', 'Western Africa', 'Internet Access (% of population)', 'Percent', 2024, 80.76, 'Technology'),
(144, 'Ghana', 'Western Africa', 'Internet Access (% of population)', 'Percent', 2025, 79.73, 'Technology'),
(145, 'Ghana', 'Western Africa', 'Reproductive Health Index', 'Index', 2020, 83.81, 'Health'),
(146, 'Ghana', 'Western Africa', 'Reproductive Health Index', 'Index', 2021, 48.68, 'Health'),
(147, 'Ghana', 'Western Africa', 'Reproductive Health Index', 'Index', 2022, 65.3, 'Health'),
(148, 'Ghana', 'Western Africa', 'Reproductive Health Index', 'Index', 2023, 46.73, 'Health'),
(149, 'Ghana', 'Western Africa', 'Reproductive Health Index', 'Index', 2024, 69.74, 'Health'),
(150, 'Ghana', 'Western Africa', 'Reproductive Health Index', 'Index', 2025, 82.33, 'Health'),
(151, 'Rwanda', 'Eastern Africa', 'GDP (current US$)', 'US dollars', 2020, 82.3, 'Economy'),
(152, 'Rwanda', 'Eastern Africa', 'GDP (current US$)', 'US dollars', 2021, 66.1, 'Economy'),
(153, 'Rwanda', 'Eastern Africa', 'GDP (current US$)', 'US dollars', 2022, 71.03, 'Economy'),
(154, 'Rwanda', 'Eastern Africa', 'GDP (current US$)', 'US dollars', 2023, 75.67, 'Economy'),
(155, 'Rwanda', 'Eastern Africa', 'GDP (current US$)', 'US dollars', 2024, 92.17, 'Economy'),
(156, 'Rwanda', 'Eastern Africa', 'GDP (current US$)', 'US dollars', 2025, 49.09, 'Economy'),
(157, 'Rwanda', 'Eastern Africa', 'Literacy Rate (% of adults)', 'Percent', 2020, 46.17, 'Education'),
(158, 'Rwanda', 'Eastern Africa', 'Literacy Rate (% of adults)', 'Percent', 2021, 43.78, 'Education'),
(159, 'Rwanda', 'Eastern Africa', 'Literacy Rate (% of adults)', 'Percent', 2022, 69.69, 'Education'),
(160, 'Rwanda', 'Eastern Africa', 'Literacy Rate (% of adults)', 'Percent', 2023, 83.83, 'Education'),
(161, 'Rwanda', 'Eastern Africa', 'Literacy Rate (% of adults)', 'Percent', 2024, 73.92, 'Education'),
(162, 'Rwanda', 'Eastern Africa', 'Literacy Rate (% of adults)', 'Percent', 2025, 56.33, 'Education'),
(163, 'Rwanda', 'Eastern Africa', 'Life Expectancy at Birth', 'Years', 2020, 71.88, 'Health'),
(164, 'Rwanda', 'Eastern Africa', 'Life Expectancy at Birth', 'Years', 2021, 93.21, 'Health'),
(165, 'Rwanda', 'Eastern Africa', 'Life Expectancy at Birth', 'Years', 2022, 47.05, 'Health'),
(166, 'Rwanda', 'Eastern Africa', 'Life Expectancy at Birth', 'Years', 2023, 52.73, 'Health'),
(167, 'Rwanda', 'Eastern Africa', 'Life Expectancy at Birth', 'Years', 2024, 71.12, 'Health'),
(168, 'Rwanda', 'Eastern Africa', 'Life Expectancy at Birth', 'Years', 2025, 89.43, 'Health'),
(169, 'Rwanda', 'Eastern Africa', 'Internet Access (% of population)', 'Percent', 2020, 92.51, 'Technology'),
(170, 'Rwanda', 'Eastern Africa', 'Internet Access (% of population)', 'Percent', 2021, 83.71, 'Technology'),
(171, 'Rwanda', 'Eastern Africa', 'Internet Access (% of population)', 'Percent', 2022, 42.81, 'Technology'),
(172, 'Rwanda', 'Eastern Africa', 'Internet Access (% of population)', 'Percent', 2023, 58.72, 'Technology'),
(173, 'Rwanda', 'Eastern Africa', 'Internet Access (% of population)', 'Percent', 2024, 82.29, 'Technology'),
(174, 'Rwanda', 'Eastern Africa', 'Internet Access (% of population)', 'Percent', 2025, 86.6, 'Technology'),
(175, 'Rwanda', 'Eastern Africa', 'Reproductive Health Index', 'Index', 2020, 78.1, 'Health'),
(176, 'Rwanda', 'Eastern Africa', 'Reproductive Health Index', 'Index', 2021, 63.74, 'Health'),
(177, 'Rwanda', 'Eastern Africa', 'Reproductive Health Index', 'Index', 2022, 79.45, 'Health'),
(178, 'Rwanda', 'Eastern Africa', 'Reproductive Health Index', 'Index', 2023, 43.02, 'Health'),
(179, 'Rwanda', 'Eastern Africa', 'Reproductive Health Index', 'Index', 2024, 46.9, 'Health'),
(180, 'Rwanda', 'Eastern Africa', 'Reproductive Health Index', 'Index', 2025, 83.02, 'Health'),
(181, 'Morocco', 'Northern Africa', 'GDP (current US$)', 'US dollars', 2020, 53.38, 'Economy'),
(182, 'Morocco', 'Northern Africa', 'GDP (current US$)', 'US dollars', 2021, 55.64, 'Economy'),
(183, 'Morocco', 'Northern Africa', 'GDP (current US$)', 'US dollars', 2022, 51.61, 'Economy'),
(184, 'Morocco', 'Northern Africa', 'GDP (current US$)', 'US dollars', 2023, 49.52, 'Economy'),
(185, 'Morocco', 'Northern Africa', 'GDP (current US$)', 'US dollars', 2024, 64.57, 'Economy'),
(186, 'Morocco', 'Northern Africa', 'GDP (current US$)', 'US dollars', 2025, 87.93, 'Economy'),
(187, 'Morocco', 'Northern Africa', 'Literacy Rate (% of adults)', 'Percent', 2020, 41.67, 'Education'),
(188, 'Morocco', 'Northern Africa', 'Literacy Rate (% of adults)', 'Percent', 2021, 74.28, 'Education'),
(189, 'Morocco', 'Northern Africa', 'Literacy Rate (% of adults)', 'Percent', 2022, 90.29, 'Education'),
(190, 'Morocco', 'Northern Africa', 'Literacy Rate (% of adults)', 'Percent', 2023, 75.1, 'Education'),
(191, 'Morocco', 'Northern Africa', 'Literacy Rate (% of adults)', 'Percent', 2024, 70.37, 'Education'),
(192, 'Morocco', 'Northern Africa', 'Literacy Rate (% of adults)', 'Percent', 2025, 62.79, 'Education'),
(193, 'Morocco', 'Northern Africa', 'Life Expectancy at Birth', 'Years', 2020, 40.18, 'Health'),
(194, 'Morocco', 'Northern Africa', 'Life Expectancy at Birth', 'Years', 2021, 90.11, 'Health'),
(195, 'Morocco', 'Northern Africa', 'Life Expectancy at Birth', 'Years', 2022, 56.16, 'Health'),
(196, 'Morocco', 'Northern Africa', 'Life Expectancy at Birth', 'Years', 2023, 50.67, 'Health'),
(197, 'Morocco', 'Northern Africa', 'Life Expectancy at Birth', 'Years', 2024, 57.82, 'Health'),
(198, 'Morocco', 'Northern Africa', 'Life Expectancy at Birth', 'Years', 2025, 87.09, 'Health'),
(199, 'Morocco', 'Northern Africa', 'Internet Access (% of population)', 'Percent', 2020, 90.73, 'Technology'),
(200, 'Morocco', 'Northern Africa', 'Internet Access (% of population)', 'Percent', 2021, 83.4, 'Technology'),
(201, 'Morocco', 'Northern Africa', 'Internet Access (% of population)', 'Percent', 2022, 65.96, 'Technology'),
(202, 'Morocco', 'Northern Africa', 'Internet Access (% of population)', 'Percent', 2023, 65.34, 'Technology'),
(203, 'Morocco', 'Northern Africa', 'Internet Access (% of population)', 'Percent', 2024, 91.66, 'Technology'),
(204, 'Morocco', 'Northern Africa', 'Internet Access (% of population)', 'Percent', 2025, 90.36, 'Technology'),
(205, 'Morocco', 'Northern Africa', 'Reproductive Health Index', 'Index', 2020, 78.67, 'Health'),
(206, 'Morocco', 'Northern Africa', 'Reproductive Health Index', 'Index', 2021, 56.51, 'Health'),
(207, 'Morocco', 'Northern Africa', 'Reproductive Health Index', 'Index', 2022, 86.43, 'Health'),
(208, 'Morocco', 'Northern Africa', 'Reproductive Health Index', 'Index', 2023, 47.44, 'Health'),
(209, 'Morocco', 'Northern Africa', 'Reproductive Health Index', 'Index', 2024, 42.11, 'Health'),
(210, 'Morocco', 'Northern Africa', 'Reproductive Health Index', 'Index', 2025, 41.9, 'Health');
 
select * from africa_development_data;

select count(*) from africa_development_data;

--1 Show all data in the table
select * from africa_development_data;
-- 2. List all records for Kenya from the year 2022 onward
select * from africa_development_data where country_name = 'Kenya' and year >= 2022;
-- 3.Retrieve GDP values for all countries:

select value from africa_development_data;

-- 4. Show Egypt’s GDP values in descending order by year
select value, year from africa_development_data where country_name = 'Egypt' 
	and indicator_name = 'GDP (current US$)'
order by year desc;

-- 5. Top 5 countries with the highest literacy rate in 2025:
select country_name, value from africa_development_data 
	where indicator_name = 'Literacy Rate (% of adults)'
	and year = '2025'
order by value desc limit 5;
-- 6. List all unique indicators tracked
select distinct indicator_category
from africa_development_data;

-- 7. Add a 5% economic growth estimate to each country's GDP for 2025.

select country_name, value, value+0.05*value as new_value from africa_development_data 
	where indicator_name = 'GDP (current US$)'
	and year = '2025';

-- 8. Average literacy rate per country
SELECT country_name, value, AVG(value) AS avg_expectancy
FROM africa_development_data
WHERE indicator_name = 'Literacy Rate (% of adults)'
GROUP BY country_name, value;
-- 9. Countries with average internet access above 60%
SELECT country_name, AVG(value) AS avg_internet_access
FROM africa_development_data
WHERE indicator_name = 'Internet Access (% of population)'
GROUP BY country_name
HAVING AVG(value) > 60
ORDER BY avg_internet_access;
-- 10. List all countries where the Health indicators average above 70.
select country_name,AVG(value) as health_indicator
from africa_development_data
where indicator_category = 'Health'
group by country_name 
having avg(value) >= 70
order by health_indicator;

-- 11. Total number of records by indicator category:
-- 12. Total GDP for Nigeria between 2020 and 2025
-- 13. Country with the highest Reproductive Health Index in 2025:
-- 14. Show the average value per indicator category across all countries.
-- 15. How many Health-related records were recorded each year?
-- 16. Countries with literacy rates categorized into Low, Medium, High
-- 17. Use CTE to show countries with internet access over 70% in 2024
-- 18. Countries with increasing literacy over the years:
-- 19. Countries whose 2025 GDP is above average GDP of all in 2025
-- 20. Update unit label for GDP from "US dollars" to "USD":