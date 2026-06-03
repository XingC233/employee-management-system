-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Dec 06, 2024 at 10:28 AM
-- Server version: 8.0.31
-- PHP Version: 8.2.0

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `employee_management_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `emergency`
--

CREATE TABLE `emergency` (
  `id` varchar(10) NOT NULL,
  `emergency_name` varchar(100) DEFAULT NULL,
  `emergency_relatiion` varchar(20) DEFAULT NULL,
  `emergency_phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `emergency`
--

INSERT INTO `emergency` (`id`, `emergency_name`, `emergency_relatiion`, `emergency_phone`) VALUES
('11123211', 'Stanislas Tunnow', 'Wife', '07208 300969'),
('11214682', 'Pittem Kare', 'Wife', ''),
('11223214', 'Agosto Hoggan', 'Boyfriend', '07760 801643'),
('11224403', '', 'Civil Partner', '07279 090043'),
('11226496', '', 'Boyfriend', '07786 830672'),
('11229804', 'Karlens Kilfether', '', '07770 850 516'),
('12110062', 'Briant Tall', 'Girlfriend', ''),
('12111088', '', '', '07776 617476'),
('12111522', 'Isador Struttman', 'Girlfriend', '07228 700712'),
('12112639', 'Stanly Grindell', 'Wife', '07325 756690'),
('12112712', 'Elsworth Roskruge', 'Wife', '07301 166168'),
('12112750', 'Jone Phelp', 'Wife', '07727 912036'),
('12113642', 'Jaynell Sprey', 'Girlfriend', '07997 333416'),
('12113666', '', 'Civil Partner', '07749 087584'),
('12114168', 'Danette Dines', '', '07777 784214'),
('12116288', 'Zeke Vennings', 'Wife', '07647 152752'),
('12116601', 'Illa O\'Hanley', 'Husband', '07632 770322'),
('12118412', 'Chrysa Stodd', 'Husband', '07196 158363'),
('12211065', 'Vittorio Deacock', 'Father', '07635 422929'),
('12211197', 'Mitchell Slessar', 'Wife', '07217 353647'),
('12211317', '', 'Wife', '07764 434396'),
('12211356', 'Elmer Viccars', '', '07734 615318'),
('12211384', '', 'Mother', '07831 106222'),
('12211435', 'Hobey Couchman', '', '07765 987470'),
('12211587', 'Saudra Cuthbertson', '', '07280 447664'),
('12211691', '', 'Civil Partner', '07586 267442'),
('12211861', 'Vernice Perrycost', 'Mother', '07705 656653'),
('12212092', '', '', ''),
('12212102', 'Cory Ioselevich', 'Civil Partner', ''),
('12212104', '', '', '07521 164356'),
('12212133', 'Annmaria McMorran', 'Father', '07995 987135'),
('12212155', '', 'Husband', ''),
('12212183', '', 'Husband', '07792 581415'),
('12212299', 'Wells Zemler', '', '07851 839533'),
('12212488', 'Gardner Brastead', 'Husband', '07256 179974'),
('1221265', '', '', '07070 997812'),
('12212691', 'Cullan Mollitt', '', '07691 319082'),
('12212751', 'Rosalynd Robet', 'Civil Partner', '07295 498242'),
('12212803', 'Nataniel Denman', 'Boyfriend', '07551 879062'),
('12212831', 'Alica Smewings', 'Mother', ''),
('12212901', 'Veda Mapson', 'Wife', ''),
('12212982', 'Patricio Speechly', 'Civil Partner', '07817 587038'),
('12212991', 'Bob Polin', 'Boyfriend', '07684 634429'),
('12213124', 'Mellisa Warriner', '', '07624 054614'),
('12213338', 'Erasmus Franchyonok', '', '07046 104357'),
('12213491', 'Arlene de Castelain', 'Mother', '07369 082498'),
('12213598', 'Marjy Widdison', '', ''),
('12213724', 'Kimbra Forman', 'Wife', ''),
('12213809', 'Cody Trymme', 'Girlfriend', '07148 668953'),
('12213841', 'Dory Skynner', 'Boyfriend', '07641 909987'),
('12213973', 'Esteban McDill', 'Civil Partner', '07812 005920'),
('12213974', 'Nikolai Agiolfinger', 'Girlfriend', '07169 431350'),
('12213983', 'Reamonn Daleman', '', '07866 713818'),
('12214007', 'Michel Archanbault', '', ''),
('12214028', 'Malory Garrals', 'Father', '07383 324090'),
('12214048', 'Bryanty Janjusevic', 'Boyfriend', '07167 846379'),
('12214105', 'Amii De Simone', 'Boyfriend', '07735 915033'),
('12214121', 'Gaylor McMurray', 'Boyfriend', '07092 071016'),
('12214152', 'Marcus Demkowicz', 'Father', ''),
('12214303', '', 'Wife', '07951 197373'),
('12214418', '', 'Civil Partner', '07040 348788'),
('1221452', 'Ella Huygen', '', '07527 612710'),
('12214573', 'Liliane Spirit', 'Girlfriend', '07180 069610'),
('12214750', 'Bonnee Parade', 'Boyfriend', '07150 674848'),
('12214822', 'Orran Dummigan', 'Father', '07769 506815'),
('12215160', '', 'Father', ''),
('12215254', 'Hussein Gurg', 'Husband', '07657 688119'),
('12215263', '', 'Boyfriend', '07528 372445'),
('12215349', 'Bendicty Jenney', '', '07335 479379'),
('12215479', '', 'Wife', '07866 056882'),
('12215484', 'Aurel Byles', 'Mother', '07371 440337'),
('12215504', 'Powell Haszard', 'Wife', '07843 627553'),
('12215537', '', 'Girlfriend', '07925 226446'),
('12215562', 'Riannon Hedgeley', 'Girlfriend', '07416 475697'),
('12215594', '', 'Boyfriend', '07140 397605'),
('12215734', 'Quillan Cotelard', '', '07402 789089'),
('12215785', 'Brose Bewsey', 'Civil Partner', '07551 210971'),
('12215805', '', 'Boyfriend', ''),
('12215877', 'Beltran Blunkett', '', '07615 215737'),
('12215968', 'Selena Gilliat', 'Girlfriend', '07459 397115'),
('12216093', 'Donalt Volcker', '', '07558 160444'),
('12216138', 'Hilliary Cullingford', '', '07663 787888'),
('12216285', 'Worth Dearn', 'Husband', '07104 872801'),
('12216342', '', 'Mother', '07038 288225'),
('12217046', 'Marrilee Gainsford', 'Father', '07838 245506'),
('1221709', 'Aigneis Mollatt', 'Husband', '07136 161512'),
('12217234', 'Judi Scanlon', 'Civil Partner', '07764 252550'),
('12217291', 'Hebert Learmond', 'Husband', '07730 757373'),
('12217385', 'Roma Getcliff', 'Husband', '07770 964810'),
('12217466', 'Rog Redman', 'Wife', '07596 559644'),
('12217623', 'Cal Maybey', 'Civil Partner', '07126 482408'),
('12217795', 'Angy Recke', 'Mother', '07027 376702'),
('12217867', 'Dorise Rait', 'Father', '07004 169110'),
('12217876', 'Ole Habard', 'Father', '07385 115626'),
('1221792', 'Jerri Allan', 'Husband', ''),
('12218012', '', '', '07571 099273'),
('12218053', 'Pierrette Renvoise', 'Wife', ''),
('12218242', 'Frazier Lob', 'Boyfriend', '07803 263257'),
('1221832', 'Brantley Zanetti', '', '07889 556088'),
('12218688', 'Katie Pryor', '', '07663 548014'),
('12218788', 'Elonore Hair', 'Father', '07428 928875'),
('12218834', 'Humfrey Easbie', 'Father', ''),
('12218854', 'Susan Steeples', 'Girlfriend', '07134 753781'),
('12218878', 'Melissa Lerer', 'Boyfriend', ''),
('12218960', 'Carmine Stickel', 'Boyfriend', ''),
('12219024', 'Kelley Porrett', 'Husband', '07333 032436'),
('1221908', 'Adoree Tomkies', 'Boyfriend', '07083 955300'),
('12219175', 'Andrej Ratke', '', '07715 401737'),
('12219204', 'Tisha Wycliff', 'Civil Partner', ''),
('12219325', '', '', ''),
('12219474', '', 'Civil Partner', '07773 365110'),
('12219510', 'Francine Marzello', 'Father', '07244 052918'),
('12219550', 'Arvy Covely', 'Girlfriend', '07146 735902'),
('12219584', 'Melesa Raoult', 'Father', '07920 910745'),
('12219595', 'Claus Starking', '', '07947 350202'),
('12219646', 'Louie Dommett', '', ''),
('12219701', 'Jordanna Buxsey', 'Mother', '07756 130401'),
('12219779', 'Gloriana Huckell', '', '07502 956122'),
('12311037', 'Leora Brownstein', 'Girlfriend', '07681 639640'),
('12311055', 'Raymond Palatini', 'Husband', ''),
('12311153', 'Quintus Battelle', 'Husband', '07478 793423'),
('12311581', '', 'Husband', ''),
('12311667', '', 'Mother', ''),
('12311703', 'Sansone Majury', 'Wife', '07750 314774'),
('12312622', 'Tedd Elcott', 'Husband', '07929 076995'),
('12312658', 'Orsola Philip', '', '07476 651024'),
('12312661', 'Barclay Whitehall', 'Girlfriend', '07935 195747'),
('12312718', 'Adiana Calveley', '', '07013 385409'),
('12313264', '', '', '07518 048416'),
('12313366', '', 'Boyfriend', ''),
('12313725', 'Gilbertina Glaisner', 'Girlfriend', '07482 265277'),
('12313980', 'Cale Aspital', '', '07150 096722'),
('12314042', '', 'Mother', ''),
('12314327', 'Rice Skentelbury', 'Father', '07208 447376'),
('12314528', '', 'Wife', '07870 741081'),
('12314667', '', '', ''),
('12315187', 'Keane Ales0', 'Civil Partner', '07707 013055'),
('12315752', 'Natasha Santoro', '', '07084 119115'),
('12315825', 'Geordie Lyall', 'Girlfriend', '07306 693225'),
('12315928', 'Derrek Gladdin', 'Civil Partner', '07860 628735'),
('12316053', '', 'Mother', '07794 304300'),
('12316237', 'Isidor Hillan', '', '07722 676666'),
('12316925', 'Cyrill Ismirnioglou', 'Husband', '07841 597997'),
('12317808', 'Abbe Needs', 'Wife', ''),
('12317934', 'Gloria Highwood', 'Boyfriend', '07196 818911'),
('12318662', 'Afton Walden', '', '07039 917113'),
('12319513', 'Bettina Evanson', 'Girlfriend', '07334 622208'),
('12319914', 'Shaine Olsson', '', '07512 967997'),
('13110482', 'Hayward Norley', 'Mother', '07832 036596'),
('13111738', '', 'Boyfriend', '07862 622159'),
('13117262', 'Marylynne Jonsson', 'Mother', '07437 831717'),
('13211973', 'Kienan Killeley', 'Father', ''),
('13212738', 'Jenica McGrudder', 'Girlfriend', '07963 860510'),
('14111094', '', 'Husband', '07183 143586'),
('14113626', 'Tabbie Gilphillan', '', '07678 551130'),
('14118236', '', 'Boyfriend', ''),
('14119372', 'Doria Johanchon', 'Civil Partner', '07036 960338'),
('14212158', 'Minda Ferrillo', 'Mother', '07056 710360'),
('14213503', 'Aluin Humbell', 'Mother', ''),
('14216011', '', 'Mother', '07532 858225'),
('14216103', 'Dacey Chasmoor', 'Mother', '07780 371203'),
('14218309', 'Brianna Harlock', 'Husband', '07181 235352'),
('14219116', '', 'Girlfriend', '07527 844139'),
('14311409', 'Viola Ferrario', 'Girlfriend', '07717 776894'),
('14311984', 'Dmitri Cranna', 'Husband', ''),
('14312012', 'Elita Pohls', 'Civil Partner', ''),
('14312778', 'Fernande Struthers', 'Father', '07699 818669'),
('14315369', 'Danette Costi', '', '07997 748914'),
('14316158', 'Denny Nicolson', 'Wife', '07123 801554'),
('14316558', 'Daria Menichillo', '', '07373 825339'),
('14319195', 'Natalina Ollis', '', ''),
('14319749', '', 'Mother', ''),
('14319953', 'Calypso Mapston', '', '07608 461696'),
('15111844', 'Artemus Gile', 'Wife', '07077 101937'),
('15112846', 'Livvy Shingles', 'Wife', ''),
('15113827', 'Kassi Flay', 'Father', '07204 608582'),
('15114920', '', '', ''),
('15118902', 'Tull North', '', '07082 174879'),
('15119246', 'Brigitta Greep', '', '07079 952137'),
('15119273', 'Ronda Mabley', 'Wife', '07342 424970'),
('15210019', 'Jeramey Czadla', 'Girlfriend', '07360 969163'),
('15210392', 'Jilly Fullbrook', 'Girlfriend', '07405 079997'),
('15211173', '', 'Father', ''),
('15212726', '', 'Girlfriend', '07933 924971'),
('15214928', 'Rosabel Rosell', 'Girlfriend', '07949 698940'),
('15218274', 'Tremayne Mumford', 'Girlfriend', '07070 829323'),
('15310538', '', 'Mother', '07654 711451'),
('15311928', '', 'Husband', ''),
('15311947', 'Burnard Yosifov', 'Girlfriend', '07231 488090'),
('15314926', 'Marlin Knight', 'Civil Partner', '07326 647976'),
('15413482', 'Nerissa Maisey', 'Wife', '07740 330980'),
('15413871', 'Letitia Normabell', 'Mother', '07295 892245'),
('15419183', 'Fayth Bazylets', 'Girlfriend', ''),
('15419236', 'Emiline McEnhill', '', '07952 777488'),
('15419427', 'Letitia Normabell', 'Mother', '07295 892245'),
('15512916', 'Isidora Hanster', '', '07736 429556'),
('15518273', '', 'Wife', '07043 095609');

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `id` varchar(10) NOT NULL,
  `name` varchar(100) NOT NULL,
  `position` varchar(255) NOT NULL,
  `salary` decimal(10,2) NOT NULL,
  `email` varchar(50) NOT NULL,
  `dob` date NOT NULL,
  `office` varchar(100) NOT NULL,
  `home_address` varchar(100) NOT NULL,
  `hired_date` date NOT NULL,
  `contract` varchar(20) NOT NULL,
  `nin` varchar(20) NOT NULL,
  `hashed_password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`id`, `name`, `position`, `salary`, `email`, `dob`, `office`, `home_address`, `hired_date`, `contract`, `nin`, `hashed_password`) VALUES
('11123211', 'Elon Bazos', 'CEO', '0.00', 'Elon.Bazos@kilburnazon.com', '1974-04-12', 'Kilburn Building', '534 Moulton Avenue', '2014-02-15', 'Full-Time', 'RE885173B', '15106d92bd064003cc409ba17c659e952309571e08be29ad3ac43f8460a3f9ea'),
('11214682', 'Jarvis Kare', 'PA', '75000.00', 'Jarvis.Kare@kilburnazon.com', '1981-03-06', 'Kilburn Building', '75631 Hazelcrest Court', '2015-11-16', 'Full-Time', 'DF625255C', '9f50cf9d0aff163b54f667cfdd6e2f821d0ff17bc71d174008d3a2df66fe3d75'),
('11223214', 'Sarah Turing', 'CTO', '0.00', 'Sarah.Turing@kilburnazon.com', '1977-08-23', 'Kilburn Building', '462 Westerfield Road', '2017-12-02', 'Full-Time', 'LQ649084C', '521a25a13119cad3b24e0e3a1eb3bba7ea2e57ed44badd0a03734cbc056a7b5c'),
('11224403', 'Steve Hopper', 'CMO', '0.00', 'Steve.Hopper@kilburnazon.com', '1986-08-27', 'Kilburn Building', '21917 Forest Place', '2015-11-11', 'Full-Time', 'BG154525C', 'cf4a4f1d5c3660d2f689bff50948b39e135c31cf9ec826d0ae81fe3baf3b8511'),
('11226496', 'Jeff Lovelace', 'CFO', '0.00', 'Jeff.Lovelace@kilburnazon.com', '1976-12-15', 'Kilburn Building', '2 Waubesa Terrace', '2016-07-16', 'Full-Time', 'SY194109A', '2f2b3b38633766e81cfdf99d3df0c3441ec2ce12a295724ffdbc9ffd28016eba'),
('11229804', 'Tracey Gates', 'COO', '0.00', 'Tracey.Gates@kilburnazon.com', '1977-10-26', 'Kilburn Building', '29916 Elmside Center', '2017-07-26', 'Full-Time', 'AN593683D', '0afef92015d2fa8084ae04ebdab148c2f0d37bf8b755731fc42c046b74dbea57'),
('12110062', 'Sheela Plews', 'Health & Safety Officer', '28546.00', 'Sheela.Plews@kilburnazon.com', '2004-12-04', 'England South Distribution Centre', '424 Nancy Terrace', '2017-08-16', 'Part-Time', 'SE804347A', '31eb9d7f75337d0de4a8e92229bcdf8224c8de61f457db1c547873769987855b'),
('12111088', 'Tierney Saura', 'Health & Safety Officer', '33774.00', 'Tierney.Saura@kilburnazon.com', '2003-08-20', 'Wales Distribution Centre', '36 Fordem Way', '2023-02-16', 'Full-Time', 'IB336855D', '1cb2fcdf91e443a90bdd232acc607e4da4d009fe22b092b1eada05c2cd8bcb05'),
('12111522', 'Marten Eskrick', 'Health & Safety Officer', '29570.00', 'Marten.Eskrick@kilburnazon.com', '1988-02-11', 'Wales Distribution Centre', '0488 Michigan Avenue', '2021-12-23', 'Part-Time', 'HO238829D', 'c9797a61d33b8103982e0ce1d12658ba5ce0a152a81a76bfcfd835c0555ecf1c'),
('12112639', 'Aurilia Dove', 'Health & Safety Officer', '23283.00', 'Aurilia.Dove@kilburnazon.com', '1998-09-27', 'Scotland Distribution Centre', '1 Corry Court', '2023-03-05', 'Full-Time', 'MZ652678D', ''),
('12112712', 'Jenda Cohrs', 'Health & Safety Officer', '32861.00', 'Jenda.Cohrs@kilburnazon.com', '2000-12-25', 'England North Distribution Centre', '85093 Stuart Point', '2023-11-23', 'Part-Time', 'IE617692A', ''),
('12112750', 'Carol Paolozzi', 'Health & Safety Officer', '25195.00', 'Carol.Paolozzi@kilburnazon.com', '1983-07-26', 'England South Distribution Centre', '56 John Wall Point', '2016-09-25', 'Part-Time', 'ME002330D', ''),
('12113642', 'Scarface Gavaran', 'Health & Safety Officer', '29686.00', 'Scarface.Gavaran@kilburnazon.com', '1996-09-23', 'England Central Distribution Centre', '51060 Anderson Drive', '2023-08-30', 'Full-Time', 'WF788117C', ''),
('12113666', 'Edythe Colisbe', 'Health & Safety Officer', '27512.00', 'Edythe.Colisbe@kilburnazon.com', '2008-07-04', 'England North Distribution Centre', '7244 Northland Alley', '2019-07-04', 'Full-Time', 'MO232288B', ''),
('12114168', 'Cymbre Braiden', 'Health & Safety Officer', '22947.00', 'Cymbre.Braiden@kilburnazon.com', '1984-03-09', 'Northern Ireland Distribution Centre', '0 Artisan Road', '2022-04-23', 'Full-Time', 'LD278104D', ''),
('12116288', 'Deeanne Westoll', 'Health & Safety Officer', '34693.00', 'Deeanne.Westoll@kilburnazon.com', '1977-12-06', 'England Central Distribution Centre', '412 North Street', '2016-09-21', 'Full-Time', 'XR656206B', ''),
('12116601', 'Christie Pischoff', 'Health & Safety Officer', '23242.00', 'Christie.Pischoff@kilburnazon.com', '1981-10-15', 'Scotland Distribution Centre', '39695 Sunbrook Plaza', '2017-01-05', 'Full-Time', 'YN332435C', ''),
('12118412', 'Bordy Langhorne', 'Health & Safety Officer', '33345.00', 'Bordy.Langhorne@kilburnazon.com', '1993-05-06', 'Northern Ireland Distribution Centre', '2 North Way', '2016-03-02', 'Full-Time', 'QS763259D', ''),
('12211065', 'Francis Horsted', 'Factory Worker', '23375.00', 'Francis.Horsted@kilburnazon.com', '1988-07-25', 'Northern Ireland Distribution Centre', '7 Crownhardt Plaza', '2023-07-29', 'Full-Time', 'GP190594B', ''),
('12211197', 'Salmon Petegre', 'Factory Worker', '22669.00', 'Salmon.Petegre@kilburnazon.com', '1978-11-11', 'Wales Distribution Centre', '65790 Buell Plaza', '2023-03-31', 'Full-Time', 'VH028029C', ''),
('12211317', 'Park Smallridge', 'Factory Worker', '29224.00', 'Park.Smallridge@kilburnazon.com', '2008-12-28', 'England North Distribution Centre', '18 Hauk Place', '2017-10-26', 'Full-Time', 'XJ058657D', ''),
('12211356', 'Brook Ewington', 'Factory Worker', '24899.00', 'Brook.Ewington@kilburnazon.com', '1995-08-24', 'England Central Distribution Centre', '2337 Schurz Park', '2018-12-31', 'Part-Time', 'PJ845064C', ''),
('12211384', 'Colman Quinion', 'Factory Worker', '26857.00', 'Colman.Quinion@kilburnazon.com', '1995-06-23', 'Scotland Distribution Centre', '906 Menomonie Circle', '2019-03-29', 'Part-Time', 'AG066537A', ''),
('12211435', 'Tommie Roxbrough', 'Factory Worker', '26893.00', 'Tommie.Roxbrough@kilburnazon.com', '2007-09-13', 'England North Distribution Centre', '81047 Summerview Trail', '2021-08-24', 'Full-Time', 'MC945932A', ''),
('12211587', 'Andres De Marchi', 'Factory Worker', '23519.00', 'Andres.De Marchi@kilburnazon.com', '1984-06-14', 'England South Distribution Centre', '895 David Alley', '2021-12-13', 'Full-Time', 'OJ510253B', ''),
('12211691', 'Rikki Pauer', 'Factory Worker', '22074.00', 'Rikki.Pauer@kilburnazon.com', '1981-12-27', 'Scotland Distribution Centre', '82787 Rowland Junction', '2020-12-12', 'Part-Time', 'FA890103C', ''),
('12211861', 'Dud Laible', 'Factory Worker', '24642.00', 'Dud.Laible@kilburnazon.com', '1985-08-26', 'England South Distribution Centre', '7747 Butternut Crossing', '2021-08-25', 'Full-Time', 'YH533098A', ''),
('12212092', 'Arleyne Cherm', 'Factory Worker', '24478.00', 'Arleyne.Cherm@kilburnazon.com', '1993-04-07', 'Scotland Distribution Centre', '48 Buhler Hill', '2018-10-10', 'Full-Time', 'ZD863526A', ''),
('12212102', 'Kittie McLaverty', 'Factory Worker', '26100.00', 'Kittie.McLaverty@kilburnazon.com', '2008-07-16', 'Scotland Distribution Centre', '49691 Forest Place', '2016-11-17', 'Part-Time', 'WC624356A', ''),
('12212104', 'Gael Poulston', 'Factory Worker', '29807.00', 'Gael.Poulston@kilburnazon.com', '2010-01-26', 'England North Distribution Centre', '484 Scoville Avenue', '2017-11-20', 'Part-Time', 'EF123771D', ''),
('12212133', 'Hymie Stratford', 'Factory Worker', '24560.00', 'Hymie.Stratford@kilburnazon.com', '1983-07-25', 'England Central Distribution Centre', '4 Armistice Place', '2017-12-08', 'Full-Time', 'QJ749434A', ''),
('12212155', 'Arie Papworth', 'Factory Worker', '23437.00', 'Arie.Papworth@kilburnazon.com', '1994-07-22', 'England South Distribution Centre', '4 Bartillon Circle', '2016-04-27', 'Full-Time', 'NS449797D', ''),
('12212183', 'Elton Brailey', 'Factory Worker', '25216.00', 'Elton.Brailey@kilburnazon.com', '1983-08-29', 'England North Distribution Centre', '1846 Eagan Center', '2021-11-23', 'Full-Time', 'NY623452C', ''),
('12212299', 'Hamel Hurtic', 'Factory Worker', '26292.00', 'Hamel.Hurtic@kilburnazon.com', '2008-01-09', 'England North Distribution Centre', '0 West Crossing', '2019-02-10', 'Full-Time', 'IU169701B', ''),
('12212488', 'Susette Hammer', 'Factory Worker', '29674.00', 'Susette.Hammer@kilburnazon.com', '1978-12-26', 'Wales Distribution Centre', '25117 Waubesa Park', '2022-11-23', 'Full-Time', 'IW817361B', ''),
('1221265', 'Russ Cutchie', 'Factory Worker', '25416.00', 'Russ.Cutchie@kilburnazon.com', '1985-09-08', 'Northern Ireland Distribution Centre', '661 Gale Road', '2015-02-15', 'Part-Time', 'BZ630455D', ''),
('12212691', 'Maris Bossom', 'Factory Worker', '24961.00', 'Maris.Bossom@kilburnazon.com', '1992-06-29', 'England Central Distribution Centre', '55 Spaight Circle', '2022-05-15', 'Part-Time', 'RG359319A', ''),
('12212751', 'Ira Wasiela', 'Factory Worker', '27487.00', 'Ira.Wasiela@kilburnazon.com', '1997-12-13', 'Wales Distribution Centre', '855 Corben Plaza', '2024-04-21', 'Full-Time', 'UR499786B', ''),
('12212803', 'Nicki Soall', 'Factory Worker', '28490.00', 'Nicki.Soall@kilburnazon.com', '1986-02-23', 'Wales Distribution Centre', '8991 Gerald Crossing', '2018-03-15', 'Full-Time', 'KQ705677B', ''),
('12212831', 'Cobb Ricart', 'Factory Worker', '26642.00', 'Cobb.Ricart@kilburnazon.com', '1987-01-22', 'Scotland Distribution Centre', '04195 Gale Plaza', '2020-05-10', 'Full-Time', 'JV246199D', ''),
('12212901', 'Nyssa Gerhold', 'Factory Worker', '28395.00', 'Nyssa.Gerhold@kilburnazon.com', '1977-11-26', 'England South Distribution Centre', '79171 Luster Drive', '2020-07-11', 'Full-Time', 'QX909374C', ''),
('12212982', 'Archer Blakely', 'Factory Worker', '24840.00', 'Archer.Blakely@kilburnazon.com', '2004-05-18', 'Northern Ireland Distribution Centre', '3 Forest Dale Drive', '2016-04-20', 'Full-Time', 'TT192832C', ''),
('12212991', 'Kerrie Weedon', 'Factory Worker', '27826.00', 'Kerrie.Weedon@kilburnazon.com', '1994-11-24', 'England South Distribution Centre', '13 Ridgeview Street', '2018-03-22', 'Full-Time', 'DD817948C', ''),
('12213124', 'Gideon Pridham', 'Factory Worker', '25612.00', 'Gideon.Pridham@kilburnazon.com', '1981-01-26', 'England North Distribution Centre', '7640 Hauk Trail', '2015-02-22', 'Full-Time', 'LY731522C', ''),
('12213338', 'Myrna Kilfedder', 'Factory Worker', '27977.00', 'Myrna.Kilfedder@kilburnazon.com', '1994-09-22', 'England Central Distribution Centre', '746 Carey Hill', '2016-09-13', 'Part-Time', 'ZN341846D', ''),
('12213491', 'Bernadene Christall', 'Factory Worker', '24461.00', 'Bernadene.Christall@kilburnazon.com', '1994-04-28', 'Scotland Distribution Centre', '4172 Melvin Street', '2015-03-15', 'Full-Time', 'IZ802514D', ''),
('12213598', 'Wendye Lightbown', 'Factory Worker', '29448.00', 'Wendye.Lightbown@kilburnazon.com', '1984-09-11', 'Northern Ireland Distribution Centre', '23476 Fair Oaks Crossing', '2019-07-25', 'Full-Time', 'YD516559D', ''),
('12213724', 'Craggie McKernan', 'Factory Worker', '26303.00', 'Craggie.McKernan@kilburnazon.com', '1979-01-26', 'Wales Distribution Centre', '6 Toban Court', '2016-03-31', 'Part-Time', 'IW726530A', ''),
('12213809', 'Tate Cowton', 'Factory Worker', '26798.00', 'Tate.Cowton@kilburnazon.com', '1996-07-02', 'England Central Distribution Centre', '1 Kensington Pass', '2019-11-07', 'Full-Time', 'MP800168B', ''),
('12213841', 'Gustavus Hinrich', 'Factory Worker', '27880.00', 'Gustavus.Hinrich@kilburnazon.com', '2010-01-25', 'Wales Distribution Centre', '11 Rockefeller Drive', '2017-04-10', 'Full-Time', 'JE689255B', ''),
('12213973', 'Andee Pulley', 'Factory Worker', '29053.00', 'Andee.Pulley@kilburnazon.com', '2006-10-28', 'Scotland Distribution Centre', '212 Mccormick Way', '2021-03-21', 'Full-Time', 'ZR122877D', ''),
('12213974', 'Sigismondo Shorland', 'Factory Worker', '26620.00', 'Sigismondo.Shorland@kilburnazon.com', '1995-01-16', 'Scotland Distribution Centre', '6 Quincy Street', '2017-01-03', 'Full-Time', 'BV974391A', ''),
('12213983', 'Norene Caurah', 'Factory Worker', '25026.00', 'Norene.Caurah@kilburnazon.com', '2007-07-23', 'England South Distribution Centre', '29 Novick Plaza', '2017-10-07', 'Full-Time', 'VA851027A', ''),
('12214007', 'Estrella de Tocqueville', 'Factory Worker', '29193.00', 'Estrella.de Tocqueville@kilburnazon.com', '1985-05-09', 'Scotland Distribution Centre', '6 Bunker Hill Plaza', '2021-01-28', 'Full-Time', 'RZ897581B', ''),
('12214028', 'Shae Piotrowski', 'Factory Worker', '22078.00', 'Shae.Piotrowski@kilburnazon.com', '1984-11-06', 'England South Distribution Centre', '469 Clyde Gallagher Way', '2022-09-05', 'Full-Time', 'ZG697320A', ''),
('12214048', 'Cece Corneck', 'Factory Worker', '24867.00', 'Cece.Corneck@kilburnazon.com', '1977-06-17', 'Scotland Distribution Centre', '5941 Everett Road', '2020-02-08', 'Full-Time', 'UE573499B', ''),
('12214105', 'Brandi Charrier', 'Factory Worker', '28395.00', 'Brandi.Charrier@kilburnazon.com', '1982-03-08', 'Wales Distribution Centre', '85503 Dahle Circle', '2019-05-04', 'Full-Time', 'IW006546D', ''),
('12214121', 'Gerek Piccop', 'Factory Worker', '27388.00', 'Gerek.Piccop@kilburnazon.com', '1984-10-26', 'Wales Distribution Centre', '52 Donald Terrace', '2021-10-10', 'Full-Time', 'TX132819D', ''),
('12214152', 'Edmon Hunnable', 'Factory Worker', '29285.00', 'Edmon.Hunnable@kilburnazon.com', '2003-01-28', 'England Central Distribution Centre', '640 Fieldstone Crossing', '2021-04-20', 'Full-Time', 'WU139834B', ''),
('12214303', 'Romeo Mc Combe', 'Factory Worker', '28963.00', 'Romeo.Mc Combe@kilburnazon.com', '2001-08-27', 'England Central Distribution Centre', '29334 Veith Alley', '2021-11-15', 'Full-Time', 'NT727673A', ''),
('12214418', 'Hamil Sonner', 'Factory Worker', '27243.00', 'Hamil.Sonner@kilburnazon.com', '1991-05-19', 'Wales Distribution Centre', '06243 Trailsway Hill', '2016-07-29', 'Full-Time', 'ZH643753A', ''),
('1221452', 'Harriott Pinn', 'Factory Worker', '29230.00', 'Harriott.Pinn@kilburnazon.com', '2009-05-28', 'Northern Ireland Distribution Centre', '94695 Oak Valley Drive', '2015-05-04', 'Full-Time', 'SB900295A', ''),
('12214573', 'Silvie Kensy', 'Factory Worker', '23750.00', 'Silvie.Kensy@kilburnazon.com', '2007-02-17', 'Wales Distribution Centre', '9 Forest Run Trail', '2018-02-14', 'Full-Time', 'KQ688135B', ''),
('12214750', 'Zorina Rumgay', 'Factory Worker', '26338.00', 'Zorina.Rumgay@kilburnazon.com', '2007-07-12', 'England North Distribution Centre', '75495 Mendota Drive', '2024-02-28', 'Full-Time', 'BE368387B', ''),
('12214822', 'Silvie Pitone', 'Factory Worker', '29524.00', 'Silvie.Pitone@kilburnazon.com', '1985-11-06', 'England North Distribution Centre', '19 Utah Junction', '2022-04-10', 'Full-Time', 'EC081603D', ''),
('12215160', 'Roma Raynham', 'Factory Worker', '25429.00', 'Roma.Raynham@kilburnazon.com', '2002-04-12', 'Wales Distribution Centre', '83055 5th Junction', '2017-07-03', 'Full-Time', 'WL256374C', ''),
('12215254', 'Bev Duddin', 'Factory Worker', '27170.00', 'Bev.Duddin@kilburnazon.com', '1979-01-11', 'Northern Ireland Distribution Centre', '13 Miller Plaza', '2019-10-18', 'Full-Time', 'RI956084A', ''),
('12215263', 'Morganica Cornell', 'Factory Worker', '22185.00', 'Morganica.Cornell@kilburnazon.com', '1976-01-24', 'England Central Distribution Centre', '555 Chinook Circle', '2023-03-03', 'Full-Time', 'PX205687D', ''),
('12215349', 'Murdock Couves', 'Factory Worker', '27174.00', 'Murdock.Couves@kilburnazon.com', '2006-10-02', 'England South Distribution Centre', '2825 Merry Parkway', '2017-10-25', 'Part-Time', 'KJ917140A', ''),
('12215479', 'Raeann McGann', 'Factory Worker', '24709.00', 'Raeann.McGann@kilburnazon.com', '1976-07-25', 'Wales Distribution Centre', '880 Ridgeview Circle', '2017-01-11', 'Full-Time', 'LH242707D', ''),
('12215484', 'Elena Pirdue', 'Factory Worker', '22682.00', 'Elena.Pirdue@kilburnazon.com', '1977-11-06', 'Wales Distribution Centre', '506 Arkansas Trail', '2017-06-20', 'Full-Time', 'VA222115A', ''),
('12215504', 'Glori Childes', 'Factory Worker', '28468.00', 'Glori.Childes@kilburnazon.com', '1990-04-03', 'Wales Distribution Centre', '83346 Montana Crossing', '2022-11-30', 'Full-Time', 'BS841445B', ''),
('12215537', 'Georgeta Wimsett', 'Factory Worker', '29149.00', 'Georgeta.Wimsett@kilburnazon.com', '2000-03-03', 'Scotland Distribution Centre', '9 Northland Avenue', '2023-09-29', 'Full-Time', 'SI936435A', ''),
('12215562', 'Silvan Murrum', 'Factory Worker', '27210.00', 'Silvan.Murrum@kilburnazon.com', '1988-11-19', 'England North Distribution Centre', '3485 Farwell Avenue', '2016-02-05', 'Full-Time', 'QR276424B', ''),
('12215594', 'Nan Branchett', 'Factory Worker', '27496.00', 'Nan.Branchett@kilburnazon.com', '2004-07-22', 'England South Distribution Centre', '8470 Dorton Pass', '2023-08-18', 'Full-Time', 'VM862134C', ''),
('12215734', 'Reinold Batcheldor', 'Factory Worker', '23196.00', 'Reinold.Batcheldor@kilburnazon.com', '1998-01-23', 'Northern Ireland Distribution Centre', '54841 Eastlawn Alley', '2020-09-26', 'Full-Time', 'HP910350D', ''),
('12215785', 'Russ Thick', 'Factory Worker', '26277.00', 'Russ.Thick@kilburnazon.com', '2002-11-08', 'Wales Distribution Centre', '10 North Way', '2018-02-12', 'Full-Time', 'FF334132C', ''),
('12215805', 'Hallsy Hitzke', 'Factory Worker', '22579.00', 'Hallsy.Hitzke@kilburnazon.com', '2002-01-09', 'England North Distribution Centre', '1543 4th Trail', '2023-05-31', 'Full-Time', 'PI475660C', ''),
('12215877', 'Grantham Croose', 'Factory Worker', '28331.00', 'Grantham.Croose@kilburnazon.com', '1986-05-24', 'Scotland Distribution Centre', '5 Jay Street', '2017-11-20', 'Full-Time', 'PA064813C', ''),
('12215968', 'Thadeus Frances', 'Factory Worker', '22214.00', 'Thadeus.Frances@kilburnazon.com', '2004-10-21', 'Wales Distribution Centre', '3489 Sunbrook Avenue', '2018-01-07', 'Full-Time', 'MP338297A', ''),
('12216093', 'Gaultiero Folini', 'Factory Worker', '25094.00', 'Gaultiero.Folini@kilburnazon.com', '2003-05-16', 'England North Distribution Centre', '4885 Southridge Street', '2023-08-08', 'Full-Time', 'BS704468C', ''),
('12216138', 'Reta Lympany', 'Factory Worker', '23051.00', 'Reta.Lympany@kilburnazon.com', '1995-01-21', 'England North Distribution Centre', '408 Meadow Valley Street', '2017-09-14', 'Full-Time', 'KT258389D', ''),
('12216285', 'Tammara Cristoforo', 'Factory Worker', '22899.00', 'Tammara.Cristoforo@kilburnazon.com', '1981-05-07', 'Scotland Distribution Centre', '9 Golf Drive', '2022-10-14', 'Full-Time', 'IM822270A', ''),
('12216342', 'Alvina Le Grys', 'Factory Worker', '22389.00', 'Alvina.Le Grys@kilburnazon.com', '1980-04-15', 'Scotland Distribution Centre', '7118 Del Mar Terrace', '2015-02-07', 'Full-Time', 'AN547962C', ''),
('12217046', 'Dehlia Jackes', 'Factory Worker', '28581.00', 'Dehlia.Jackes@kilburnazon.com', '1984-08-13', 'Scotland Distribution Centre', '193 Village Green Hill', '2022-12-08', 'Full-Time', 'RV614094A', ''),
('1221709', 'Emmey Hirtz', 'Factory Worker', '27263.00', 'Emmey.Hirtz@kilburnazon.com', '2005-11-30', 'England South Distribution Centre', '2 Sunfield Parkway', '2020-07-31', 'Full-Time', 'GV786046B', ''),
('12217234', 'Jozef Stinton', 'Factory Worker', '23923.00', 'Jozef.Stinton@kilburnazon.com', '1991-05-19', 'England Central Distribution Centre', '2191 Eagle Crest Road', '2015-06-19', 'Part-Time', 'CK472140C', ''),
('12217291', 'Melantha Merricks', 'Factory Worker', '28884.00', 'Melantha.Merricks@kilburnazon.com', '1976-03-23', 'Wales Distribution Centre', '03738 Prairie Rose Road', '2019-09-26', 'Part-Time', 'MI009758A', ''),
('12217385', 'Shannah Langelaan', 'Factory Worker', '25837.00', 'Shannah.Langelaan@kilburnazon.com', '1982-04-23', 'Northern Ireland Distribution Centre', '89 Vermont Parkway', '2015-06-17', 'Full-Time', 'YK800571D', ''),
('12217466', 'Joelynn Dorgan', 'Factory Worker', '22660.00', 'Joelynn.Dorgan@kilburnazon.com', '1989-08-08', 'England Central Distribution Centre', '556 Merchant Drive', '2016-01-02', 'Full-Time', 'QQ562762D', ''),
('12217623', 'Ebba MacLeese', 'Factory Worker', '25826.00', 'Ebba.MacLeese@kilburnazon.com', '1989-05-23', 'England North Distribution Centre', '6 Ridgeway Place', '2015-11-29', 'Full-Time', 'DV715327B', ''),
('12217795', 'Monty Ambrozik', 'Factory Worker', '25346.00', 'Monty.Ambrozik@kilburnazon.com', '1979-10-17', 'England Central Distribution Centre', '1538 Linden Way', '2024-01-24', 'Full-Time', 'XL643171C', ''),
('12217867', 'Austin Lambertini', 'Factory Worker', '23623.00', 'Austin.Lambertini@kilburnazon.com', '1983-02-10', 'Scotland Distribution Centre', '0365 Ludington Terrace', '2021-12-03', 'Full-Time', 'DB481685B', ''),
('12217876', 'Matias Tuttle', 'Factory Worker', '25796.00', 'Matias.Tuttle@kilburnazon.com', '1977-01-02', 'Northern Ireland Distribution Centre', '12 Holmberg Alley', '2017-01-21', 'Full-Time', 'CM486322A', ''),
('1221792', 'Gregg Schiell', 'Factory Worker', '25773.00', 'Gregg.Schiell@kilburnazon.com', '1978-10-02', 'Northern Ireland Distribution Centre', '4 Bay Street', '2023-10-10', 'Full-Time', 'FD270800C', ''),
('12218012', 'Linoel Leyfield', 'Factory Worker', '28948.00', 'Linoel.Leyfield@kilburnazon.com', '1997-01-29', 'Wales Distribution Centre', '7183 Huxley Street', '2016-02-13', 'Full-Time', 'MD948062C', ''),
('12218053', 'Judith Ingry', 'Factory Worker', '23852.00', 'Judith.Ingry@kilburnazon.com', '1985-11-20', 'Scotland Distribution Centre', '1378 Caliangt Way', '2022-05-03', 'Full-Time', 'NN501872D', ''),
('12218242', 'Bliss Scarlon', 'Factory Worker', '29838.00', 'Bliss.Scarlon@kilburnazon.com', '1995-08-15', 'Scotland Distribution Centre', '98 Acker Road', '2021-06-08', 'Full-Time', 'FX964363B', ''),
('1221832', 'Cristin Loudian', 'Factory Worker', '29058.00', 'Cristin.Loudian@kilburnazon.com', '1989-06-18', 'England Central Distribution Centre', '86 Fairview Drive', '2016-04-27', 'Full-Time', 'OM263026A', ''),
('12218688', 'Randee Hedgeman', 'Factory Worker', '24395.00', 'Randee.Hedgeman@kilburnazon.com', '2003-11-22', 'England South Distribution Centre', '68 Mcbride Road', '2019-08-21', 'Full-Time', 'UN052491C', ''),
('12218788', 'Philis Dosdale', 'Factory Worker', '29490.00', 'Philis.Dosdale@kilburnazon.com', '1980-10-24', 'England South Distribution Centre', '70 Delaware Street', '2021-07-13', 'Full-Time', 'NV495682B', ''),
('12218834', 'Lyndel Ivankov', 'Factory Worker', '27114.00', 'Lyndel.Ivankov@kilburnazon.com', '1980-10-08', 'Wales Distribution Centre', '3017 Arapahoe Center', '2019-04-19', 'Full-Time', 'UC182199C', ''),
('12218854', 'Janie Gavaran', 'Factory Worker', '29163.00', 'Janie.Gavaran@kilburnazon.com', '2008-07-10', 'Northern Ireland Distribution Centre', '21 Monterey Drive', '2022-10-19', 'Part-Time', 'JB759596D', ''),
('12218878', 'Lari Lesaunier', 'Factory Worker', '26072.00', 'Lari.Lesaunier@kilburnazon.com', '1997-02-16', 'Wales Distribution Centre', '44 Dakota Avenue', '2022-08-16', 'Full-Time', 'EY051190D', ''),
('12218960', 'Rockwell Bradshaw', 'Factory Worker', '23982.00', 'Rockwell.Bradshaw@kilburnazon.com', '1994-02-11', 'Scotland Distribution Centre', '232 Colorado Trail', '2016-05-26', 'Full-Time', 'AE765414B', ''),
('12219024', 'Myrtia Querree', 'Factory Worker', '25277.00', 'Myrtia.Querree@kilburnazon.com', '1985-07-17', 'Wales Distribution Centre', '9 Claremont Plaza', '2017-12-11', 'Full-Time', 'EO523284A', ''),
('1221908', 'Lock McCurrie', 'Factory Worker', '26375.00', 'Lock.McCurrie@kilburnazon.com', '2004-07-21', 'England South Distribution Centre', '25218 Eastlawn Terrace', '2022-07-19', 'Full-Time', 'PU212720A', ''),
('12219175', 'Suzanne Spillane', 'Factory Worker', '23367.00', 'Suzanne.Spillane@kilburnazon.com', '1987-10-30', 'Wales Distribution Centre', '6945 Logan Street', '2019-08-26', 'Full-Time', 'VC486847C', ''),
('12219204', 'Lovell Pullan', 'Factory Worker', '27984.00', 'Lovell.Pullan@kilburnazon.com', '1987-07-19', 'England South Distribution Centre', '1586 Gina Avenue', '2015-12-08', 'Full-Time', 'GU758119B', ''),
('12219325', 'Atlanta Wimmer', 'Factory Worker', '26637.00', 'Atlanta.Wimmer@kilburnazon.com', '1996-11-17', 'England North Distribution Centre', '6286 Burrows Plaza', '2022-06-17', 'Full-Time', 'VH221989D', ''),
('12219474', 'Carmelina Draxford', 'Factory Worker', '23557.00', 'Carmelina.Draxford@kilburnazon.com', '1983-06-23', 'England North Distribution Centre', '22104 Sundown Hill', '2018-06-20', 'Full-Time', 'SF517589B', ''),
('12219510', 'Alice Dunklee', 'Factory Worker', '28410.00', 'Alice.Dunklee@kilburnazon.com', '2003-05-28', 'England South Distribution Centre', '615 Anhalt Circle', '2020-07-26', 'Full-Time', 'AF026052C', ''),
('12219550', 'Duky Belfit', 'Factory Worker', '27710.00', 'Duky.Belfit@kilburnazon.com', '1977-02-27', 'England South Distribution Centre', '66619 Ruskin Avenue', '2023-01-07', 'Full-Time', 'ME613124D', ''),
('12219584', 'Fernandina Pietrzyk', 'Factory Worker', '27538.00', 'Fernandina.Pietrzyk@kilburnazon.com', '1991-09-03', 'Northern Ireland Distribution Centre', '797 Reinke Park', '2015-12-01', 'Full-Time', 'OD878006D', ''),
('12219595', 'Octavius Campkin', 'Factory Worker', '27289.00', 'Octavius.Campkin@kilburnazon.com', '1999-01-15', 'Wales Distribution Centre', '15 Meadow Vale Drive', '2022-11-03', 'Full-Time', 'TT300300B', ''),
('12219646', 'Nolie Maiklem', 'Factory Worker', '28901.00', 'Nolie.Maiklem@kilburnazon.com', '1997-07-02', 'Scotland Distribution Centre', '32022 Haas Pass', '2018-08-19', 'Full-Time', 'YY366239A', ''),
('12219701', 'Graham Pannett', 'Factory Worker', '23595.00', 'Graham.Pannett@kilburnazon.com', '1994-12-16', 'Northern Ireland Distribution Centre', '64489 Luster Circle', '2021-02-03', 'Full-Time', 'JT025781C', ''),
('12219779', 'Muffin Herion', 'Factory Worker', '24658.00', 'Muffin.Herion@kilburnazon.com', '1986-10-13', 'England South Distribution Centre', '2523 Mcbride Avenue', '2021-07-15', 'Full-Time', 'RF555700B', ''),
('12311037', 'Bettina Karby', 'Delivery Driver', '29913.00', 'Bettina.Karby@kilburnazon.com', '2004-02-11', 'England Central Distribution Centre', '42818 Farragut Park', '2016-08-29', 'Full-Time', 'DC674435A', ''),
('12311055', 'Elora Lundbech', 'Delivery Driver', '31513.00', 'Elora.Lundbech@kilburnazon.com', '1983-01-31', 'England South Distribution Centre', '2597 Hintze Court', '2020-03-31', 'Full-Time', 'TP864527A', ''),
('12311153', 'Prissie Berthome', 'Delivery Driver', '25745.00', 'Prissie.Berthome@kilburnazon.com', '1990-09-22', 'England North Distribution Centre', '27 Sunnyside Parkway', '2017-02-21', 'Full-Time', 'ER911659C', ''),
('12311581', 'Hesther Mallows', 'Delivery Driver', '27848.00', 'Hesther.Mallows@kilburnazon.com', '2000-12-26', 'England North Distribution Centre', '51052 Hazelcrest Pass', '2024-02-28', 'Full-Time', 'XH223005D', ''),
('12311667', 'Ursuline Boltwood', 'Delivery Driver', '30717.00', 'Ursuline.Boltwood@kilburnazon.com', '1996-11-23', 'England South Distribution Centre', '00426 Erie Place', '2024-01-03', 'Full-Time', 'XT806503B', ''),
('12311703', 'Elsworth Vannuccini', 'Delivery Driver', '26213.00', 'Elsworth.Vannuccini@kilburnazon.com', '2004-10-15', 'England South Distribution Centre', '1 Killdeer Parkway', '2023-10-18', 'Full-Time', 'LL003960D', ''),
('12312622', 'Tish Armsden', 'Delivery Driver', '31890.00', 'Tish.Armsden@kilburnazon.com', '2007-10-08', 'Wales Distribution Centre', '1 Holy Cross Alley', '2021-01-31', 'Full-Time', 'MA003782C', ''),
('12312658', 'Kailey Gilfoy', 'Delivery Driver', '25278.00', 'Kailey.Gilfoy@kilburnazon.com', '1992-03-22', 'Scotland Distribution Centre', '6 Cardinal Pass', '2018-12-26', 'Full-Time', 'XX406929D', ''),
('12312661', 'Yance Colenutt', 'Delivery Driver', '34275.00', 'Yance.Colenutt@kilburnazon.com', '1977-04-08', 'England North Distribution Centre', '3 Dwight Hill', '2018-01-11', 'Freelance', 'EX860931B', ''),
('12312718', 'Jessee Gilliatt', 'Delivery Driver', '33264.00', 'Jessee.Gilliatt@kilburnazon.com', '1986-05-19', 'Wales Distribution Centre', '1 Ridgeview Court', '2016-02-03', 'Full-Time', 'GP806436B', ''),
('12313264', 'Leyla Boraston', 'Delivery Driver', '26346.00', 'Leyla.Boraston@kilburnazon.com', '1976-07-26', 'Wales Distribution Centre', '494 Grim Alley', '2020-06-28', 'Full-Time', 'WB171749D', ''),
('12313366', 'Nelson Gabala', 'Delivery Driver', '28300.00', 'Nelson.Gabala@kilburnazon.com', '1975-10-14', 'England Central Distribution Centre', '60618 Fremont Crossing', '2016-11-17', 'Part-Time', 'BK288308D', ''),
('12313725', 'Tedda Howle', 'Delivery Driver', '32593.00', 'Tedda.Howle@kilburnazon.com', '1997-03-15', 'England South Distribution Centre', '581 Pepper Wood Lane', '2017-08-15', 'Full-Time', 'WU418446C', ''),
('12313980', 'Natalie Riggert', 'Delivery Driver', '31733.00', 'Natalie.Riggert@kilburnazon.com', '1984-06-30', 'Northern Ireland Distribution Centre', '0 Melvin Plaza', '2016-07-29', 'Full-Time', 'DZ022802D', ''),
('12314042', 'Courtnay Glowach', 'Delivery Driver', '29544.00', 'Courtnay.Glowach@kilburnazon.com', '1999-05-14', 'England North Distribution Centre', '6 Red Cloud Plaza', '2015-05-12', 'Part-Time', 'MY766732B', ''),
('12314327', 'Lucien Pfeiffer', 'Delivery Driver', '28500.00', 'Lucien.Pfeiffer@kilburnazon.com', '1981-06-12', 'Northern Ireland Distribution Centre', '56692 Esker Plaza', '2018-11-01', 'Freelance', 'AA005657A', ''),
('12314528', 'Kingsley Santoro', 'Delivery Driver', '33011.00', 'Kingsley.Santoro@kilburnazon.com', '2005-05-31', 'Scotland Distribution Centre', '5 Anderson Center', '2017-07-28', 'Part-Time', 'JS005009C', ''),
('12314667', 'Sileas Brooksbank', 'Delivery Driver', '25331.00', 'Sileas.Brooksbank@kilburnazon.com', '1993-05-27', 'Scotland Distribution Centre', '1364 Hermina Alley', '2019-10-06', 'Freelance', 'JF077926D', ''),
('12315187', 'Cayla Manginot', 'Delivery Driver', '30474.00', 'Cayla.Manginot@kilburnazon.com', '2005-08-03', 'Scotland Distribution Centre', '446 Springs Pass', '2021-12-20', 'Full-Time', 'PW746511A', ''),
('12315752', 'Evvie Chesters', 'Delivery Driver', '26877.00', 'Evvie.Chesters@kilburnazon.com', '1997-09-04', 'Northern Ireland Distribution Centre', '84068 Sycamore Trail', '2015-07-14', 'Freelance', 'AN202720C', ''),
('12315825', 'Dorita Ilyunin', 'Delivery Driver', '25521.00', 'Dorita.Ilyunin@kilburnazon.com', '2002-07-09', 'Wales Distribution Centre', '6902 La Follette Pass', '2018-03-13', 'Full-Time', 'OU700204C', ''),
('12315928', 'Rubetta Dienes', 'Delivery Driver', '30488.00', 'Rubetta.Dienes@kilburnazon.com', '2009-04-22', 'England Central Distribution Centre', '43037 Little Fleur Road', '2018-02-12', 'Full-Time', 'TP293641C', ''),
('12316053', 'Donn Muscat', 'Delivery Driver', '27092.00', 'Donn.Muscat@kilburnazon.com', '1999-05-26', 'Wales Distribution Centre', '2269 Marquette Terrace', '2022-11-06', 'Full-Time', 'MM977993D', ''),
('12316237', 'Bald Spindler', 'Delivery Driver', '28972.00', 'Bald.Spindler@kilburnazon.com', '1977-11-12', 'Northern Ireland Distribution Centre', '894 Stoughton Way', '2018-08-29', 'Full-Time', 'KY965343C', ''),
('12316925', 'Jacklyn Schuricke', 'Delivery Driver', '28147.00', 'Jacklyn.Schuricke@kilburnazon.com', '1999-11-21', 'England Central Distribution Centre', '13653 Granby Pass', '2016-08-17', 'Full-Time', 'TW771202A', ''),
('12317808', 'Philippine Hinchcliffe', 'Delivery Driver', '32534.00', 'Philippine.Hinchcliffe@kilburnazon.com', '2003-04-24', 'Scotland Distribution Centre', '29800 Main Alley', '2015-08-13', 'Freelance', 'FZ330174A', ''),
('12317934', 'Phylis Shemwell', 'Delivery Driver', '26136.00', 'Phylis.Shemwell@kilburnazon.com', '1987-11-05', 'Northern Ireland Distribution Centre', '5604 Chinook Hill', '2016-04-08', 'Full-Time', 'LT510431B', ''),
('12318662', 'Viki Maddinon', 'Delivery Driver', '31908.00', 'Viki.Maddinon@kilburnazon.com', '1990-03-09', 'England North Distribution Centre', '42 Thierer Center', '2020-03-15', 'Freelance', 'TI165499C', ''),
('12319513', 'Hillie Hele', 'Delivery Driver', '33855.00', 'Hillie.Hele@kilburnazon.com', '1999-02-04', 'England Central Distribution Centre', '820 Graceland Place', '2021-07-25', 'Full-Time', 'ZO227530D', ''),
('12319914', 'Saidee Favela', 'Delivery Driver', '31935.00', 'Saidee.Favela@kilburnazon.com', '1999-04-16', 'England South Distribution Centre', '94 Ruskin Street', '2016-11-10', 'Full-Time', 'ZV971333B', ''),
('13110482', 'Jayme Greiswood', 'Accountant', '33681.00', 'Jayme.Greiswood@kilburnazon.com', '1991-11-11', 'Kilburn Building', '70 Farragut Lane', '2018-08-16', 'Full-Time', 'PH455369B', ''),
('13111738', 'Mirabella Gullane', 'Accountant', '38988.00', 'Mirabella.Gullane@kilburnazon.com', '1996-05-20', 'Lewis Building', '3 Beilfuss Trail', '2020-12-28', 'Part-Time', 'KF883937B', ''),
('13117262', 'Samara Le febre', 'Accountant', '44372.00', 'Samara.Le febre@kilburnazon.com', '1990-05-16', 'Lewis Building', '200 Delladonna Terrace', '2021-12-14', 'Full-Time', 'XA964107B', ''),
('13211973', 'Elden Toy', 'Financial Analyst', '39153.00', 'Elden.Toy@kilburnazon.com', '2004-06-04', 'Lewis Building', '2816 Florence Crossing', '2023-01-02', 'Full-Time', 'NL822476D', ''),
('13212738', 'Paolo Lewin', 'Financial Analyst', '32254.00', 'Paolo.Lewin@kilburnazon.com', '1995-07-27', 'Kilburn Building', '84332 Oak Plaza', '2020-08-13', 'Full-Time', 'RI019366A', ''),
('14111094', 'Gerek Davenell', 'Brand Developer', '28285.00', 'Gerek.Davenell@kilburnazon.com', '1993-07-28', 'Lewis Building', '057 Dixon Park', '2020-09-20', 'Freelance', 'ZX739819A', ''),
('14113626', 'Eberhard Pepi', 'Brand Developer', '23218.00', 'Eberhard.Pepi@kilburnazon.com', '1978-09-03', 'Kilburn Building', '4323 Vernon Lane', '2020-08-11', 'Full-Time', 'BY151362A', ''),
('14118236', 'Emogene Burchard', 'Brand Developer', '25249.00', 'Emogene.Burchard@kilburnazon.com', '1988-07-19', 'Broadgate Tower', '25 Arkansas Trail', '2022-09-29', 'Part-Time', 'UZ112160A', ''),
('14119372', 'Peirce Stoyell', 'Brand Developer', '22515.00', 'Peirce.Stoyell@kilburnazon.com', '1982-10-03', 'Lewis Building', '903 Claremont Street', '2020-10-13', 'Freelance', 'VQ308399D', ''),
('14212158', 'Zacharias Tomlett', 'Industry Researcher', '28703.00', 'Zacharias.Tomlett@kilburnazon.com', '1986-08-20', 'Lewis Building', '679 Brown Hill', '2018-05-01', 'Full-Time', 'TK940382B', ''),
('14213503', 'Merle Lehrahan', 'Industry Researcher', '29514.00', 'Merle.Lehrahan@kilburnazon.com', '1990-12-16', 'Lewis Building', '22 Aberg Trail', '2024-03-03', 'Full-Time', 'CP398627A', ''),
('14216011', 'Berny Mountstephen', 'Industry Researcher', '24129.00', 'Berny.Mountstephen@kilburnazon.com', '1986-12-16', 'Lewis Building', '5347 Vermont Parkway', '2020-11-07', 'Full-Time', 'CM316192A', ''),
('14216103', 'Doretta Lavrick', 'Industry Researcher', '25206.00', 'Doretta.Lavrick@kilburnazon.com', '2002-03-02', 'Lewis Building', '72342 Swallow Drive', '2019-10-11', 'Full-Time', 'IN506488A', ''),
('14218309', 'Colette McChruiter', 'Industry Researcher', '28946.00', 'Colette.McChruiter@kilburnazon.com', '1996-09-27', 'Broadgate Tower', '227 Green Ridge Junction', '2023-05-01', 'Freelance', 'YK615192A', ''),
('14219116', 'Cosmo Challicombe', 'Industry Researcher', '27254.00', 'Cosmo.Challicombe@kilburnazon.com', '1997-02-13', 'Kilburn Building', '87 Comanche Trail', '2019-11-29', 'Full-Time', 'IB014432A', ''),
('14311409', 'Karlotte Jeffry', 'Product Designer', '23759.00', 'Karlotte.Jeffry@kilburnazon.com', '1991-07-20', 'Kilburn Building', '964 Fordem Drive', '2023-11-13', 'Full-Time', 'VP996371C', ''),
('14311984', 'Annis Cranna', 'Product Designer', '24243.00', 'Annis.Cranna@kilburnazon.com', '1987-08-17', 'Broadgate Tower', '26 Bay Court', '2021-05-18', 'Full-Time', 'RJ336182A', ''),
('14312012', 'Ondrea Brewitt', 'Product Designer', '22872.00', 'Ondrea.Brewitt@kilburnazon.com', '1979-12-18', 'Kilburn Building', '47 Welch Way', '2016-06-02', 'Full-Time', 'WQ882395C', ''),
('14312778', 'Andris O\'Coskerry', 'Product Designer', '23747.00', 'Andris.O\'Coskerry@kilburnazon.com', '1988-04-08', 'Broadgate Tower', '70267 Hallows Plaza', '2017-04-05', 'Full-Time', 'DE252849D', ''),
('14315369', 'Uta Ashbee', 'Product Designer', '23762.00', 'Uta.Ashbee@kilburnazon.com', '1989-10-09', 'Lewis Building', '73746 Commercial Pass', '2015-12-30', 'Full-Time', 'RY032334C', ''),
('14316158', 'Janessa Hilldrup', 'Product Designer', '24021.00', 'Janessa.Hilldrup@kilburnazon.com', '2008-07-12', 'Lewis Building', '7 Dorton Way', '2016-08-21', 'Full-Time', 'JO147528A', ''),
('14316558', 'Portie Shera', 'Product Designer', '25682.00', 'Portie.Shera@kilburnazon.com', '1989-12-28', 'Kilburn Building', '263 Old Gate Road', '2016-02-04', 'Full-Time', 'AU408831D', ''),
('14319195', 'Loutitia Marsay', 'Product Designer', '29351.00', 'Loutitia.Marsay@kilburnazon.com', '1999-05-15', 'Kilburn Building', '19713 Jenna Trail', '2020-10-30', 'Full-Time', 'KF921497D', ''),
('14319749', 'Brendon Pinck', 'Product Designer', '25881.00', 'Brendon.Pinck@kilburnazon.com', '1983-03-15', 'Kilburn Building', '1 Aberg Road', '2021-09-10', 'Full-Time', 'QT527452D', ''),
('14319953', 'Cornelle Plowright', 'Product Designer', '28686.00', 'Cornelle.Plowright@kilburnazon.com', '1993-03-15', 'Kilburn Building', '8902 Eastlawn Court', '2015-03-22', 'Full-Time', 'UG075011C', ''),
('15111844', 'Tiphany Ricci', 'Front End Developer', '38197.00', 'Tiphany.Ricci@kilburnazon.com', '1987-12-19', 'Lewis Building', '71746 Division Court', '2018-11-21', 'Freelance', 'OJ317301B', ''),
('15112846', 'Quintina Stannard', 'Front End Developer', '48586.00', 'Quintina.Stannard@kilburnazon.com', '2002-10-24', 'Lewis Building', '695 Mariners Cove Court', '2018-04-30', 'Part-Time', 'OS711286D', ''),
('15113827', 'Codie Beards', 'Front End Developer', '38820.00', 'Codie.Beards@kilburnazon.com', '2004-11-17', 'Kilburn Building', '7 Corben Road', '2024-03-12', 'Freelance', 'QS611097B', ''),
('15114920', 'Archie Mongeot', 'Front End Developer', '46420.00', 'Archie.Mongeot@kilburnazon.com', '1986-06-05', 'Kilburn Building', '210 Lake View Pass', '2023-04-05', 'Freelance', 'DS458797C', ''),
('15118902', 'Torrey Lidgertwood', 'Front End Developer', '37008.00', 'Torrey.Lidgertwood@kilburnazon.com', '2006-02-12', 'Lewis Building', '366 Eagle Crest Park', '2023-05-07', 'Full-Time', 'MB541802C', ''),
('15119246', 'Felisha Folke', 'Front End Developer', '38958.00', 'Felisha.Folke@kilburnazon.com', '1982-07-29', 'Broadgate Tower', '0773 Del Mar Place', '2018-08-14', 'Part-Time', 'DY315283B', ''),
('15119273', 'Jolene Leeuwerink', 'Front End Developer', '43182.00', 'Jolene.Leeuwerink@kilburnazon.com', '1989-03-28', 'Broadgate Tower', '7 Comanche Hill', '2018-01-24', 'Part-Time', 'FL470973C', ''),
('15210019', 'Philipa Secret', 'Back End Developer', '39583.00', 'Philipa.Secret@kilburnazon.com', '1995-12-15', 'Broadgate Tower', '02657 Summit Place', '2020-02-05', 'Part-Time', 'BU955906D', ''),
('15210392', 'Gert Romagnosi', 'Back End Developer', '37617.00', 'Gert.Romagnosi@kilburnazon.com', '1995-04-29', 'Kilburn Building', '81 Mallard Alley', '2016-08-21', 'Full-Time', 'TG492624A', ''),
('15211173', 'Colas Rignoldes', 'Back End Developer', '35925.00', 'Colas.Rignoldes@kilburnazon.com', '1982-09-21', 'Kilburn Building', '1448 Springview Point', '2022-04-09', 'Full-Time', 'TM708308D', ''),
('15212726', 'Ad Gitthouse', 'Back End Developer', '38896.00', 'Ad.Gitthouse@kilburnazon.com', '2008-05-06', 'Lewis Building', '85018 Bluejay Way', '2018-08-21', 'Full-Time', 'YF342757B', ''),
('15214928', 'Eb Scotter', 'Back End Developer', '35585.00', 'Eb.Scotter@kilburnazon.com', '2001-09-25', 'Kilburn Building', '8295 Milwaukee Junction', '2021-11-14', 'Freelance', 'UQ114832D', ''),
('15218274', 'Brooke Bevir', 'Back End Developer', '41271.00', 'Brooke.Bevir@kilburnazon.com', '1992-12-08', 'Broadgate Tower', '9456 Charing Cross Parkway', '2020-04-15', 'Full-Time', 'SJ671620A', ''),
('15310538', 'Barnie Howsden', 'Full Stack Developer', '78124.00', 'Barnie.Howsden@kilburnazon.com', '2004-05-28', 'Lewis Building', '940 Green Ridge Crossing', '2017-04-26', 'Part-Time', 'QW437381C', ''),
('15311928', 'Hobard McQuillen', 'Full Stack Developer', '68912.00', 'Hobard.McQuillen@kilburnazon.com', '1981-12-30', 'Lewis Building', '147 Clarendon Lane', '2023-11-24', 'Part-Time', 'VN239373D', ''),
('15311947', 'Tamqrah Havill', 'Full Stack Developer', '89016.00', 'Tamqrah.Havill@kilburnazon.com', '1974-11-30', 'Kilburn Building', '03 Monument Trail', '2019-11-23', 'Part-Time', 'ZU142453A', ''),
('15314926', 'Brunhilde Doring', 'Full Stack Developer', '82064.00', 'Brunhilde.Doring@kilburnazon.com', '1989-03-04', 'Lewis Building', '8 Canary Terrace', '2023-06-05', 'Full-Time', 'DY737542D', ''),
('15413482', 'Brande Setch', 'Junior Developer', '53173.00', 'Brande.Setch@kilburnazon.com', '2000-06-01', 'Kilburn Building', '2 Columbus Terrace', '2020-09-11', 'Full-Time', 'CM199844A', ''),
('15413871', 'Tobit Blacker', 'Junior Developer', '22000.00', 'Tobit.Blacker@kilburnazon.com', '2005-09-26', 'Broadgate Tower', '77241 Arapahoe Court', '2023-01-21', 'Internship', 'PX409930A', ''),
('15419183', 'Bevvy Counihan', 'Junior Developer', '95590.00', 'Bevvy.Counihan@kilburnazon.com', '1992-04-05', 'Broadgate Tower', '20943 Everett Park', '2023-07-04', 'Part-Time', 'CU409429A', ''),
('15419236', 'Raynard Scriviner', 'Junior Developer', '68175.00', 'Raynard.Scriviner@kilburnazon.com', '2008-03-27', 'Kilburn Building', '531 Hoard Place', '2023-03-26', 'Part-Time', 'ST135719D', ''),
('15419427', 'Fergus Blacker', 'Junior Developer', '22000.00', 'Fergus.Blacker@kilburnazon.com', '2005-09-26', 'Broadgate Tower', '77241 Arapahoe Court', '2023-01-21', 'Internship', 'AJ281735A', ''),
('15512916', 'Sherye Larrat', 'Cyber Security', '63743.00', 'Sherye.Larrat@kilburnazon.com', '1993-12-23', 'Kilburn Building', '700 Harper Alley', '2018-03-08', 'Part-Time', 'ZK749313A', ''),
('15518273', 'Julissa Pedrocchi', 'Cyber Security', '62946.00', 'Julissa.Pedrocchi@kilburnazon.com', '1989-02-28', 'Lewis Building', '23483 Clove Circle', '2022-02-21', 'Part-Time', 'XA340620B', '');

-- --------------------------------------------------------

--
-- Table structure for table `leave`
--

CREATE TABLE `leave` (
  `leave_id` int NOT NULL,
  `id` varchar(10) NOT NULL,
  `leave_type` varchar(10) DEFAULT NULL,
  `lsd` date DEFAULT NULL,
  `led` date DEFAULT NULL,
  `note` varchar(255) DEFAULT NULL,
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `leave`
--

INSERT INTO `leave` (`leave_id`, `id`, `leave_type`, `lsd`, `led`, `note`, `status`) VALUES
(1, '26426838', 'sick', '2024-11-05', '2024-11-07', 'shabi', 'Approved'),
(2, '26426838', 'sick', '2024-11-05', '2024-11-08', 'cnm', 'Rejected'),
(3, '26426838', 'personal', '2024-11-05', '2024-11-08', 'cnm', 'Approved'),
(4, '26426838', 'sick', '2024-11-05', '2024-11-07', 'cnm', 'Approved'),
(5, '26426838', 'personal', '2024-07-05', '2024-11-12', 'nmd', 'Approved'),
(6, '42698768', 'sick', '2024-11-05', '2025-01-01', 'BABA WOAINI', 'Rejected');

-- --------------------------------------------------------

--
-- Table structure for table `payroll`
--

CREATE TABLE `payroll` (
  `payroll_id` int NOT NULL,
  `id` varchar(10) NOT NULL,
  `base_salary` decimal(10,2) DEFAULT NULL,
  `bonus` decimal(10,2) DEFAULT NULL,
  `incentives` decimal(10,2) DEFAULT NULL,
  `allowances` decimal(10,2) DEFAULT NULL,
  `tax_deductions` decimal(10,2) DEFAULT NULL,
  `insurance_deductions` decimal(10,2) DEFAULT NULL,
  `retirement_contributions` decimal(10,2) DEFAULT NULL,
  `net_pay` decimal(10,2) DEFAULT NULL,
  `pay_period_start` date DEFAULT NULL,
  `pay_period_end` date DEFAULT NULL,
  `report_generated_on` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `payroll`
--

INSERT INTO `payroll` (`payroll_id`, `id`, `base_salary`, `bonus`, `incentives`, `allowances`, `tax_deductions`, `insurance_deductions`, `retirement_contributions`, `net_pay`, `pay_period_start`, `pay_period_end`, `report_generated_on`) VALUES
(1, '12213841', '27880.00', '5000.00', '2000.00', '1500.00', '10000.00', '2000.00', '2500.00', '21880.00', '2024-11-01', '2024-11-30', '2024-12-05 21:15:19'),
(2, '12314327', '28500.00', '6000.00', '2000.00', '1500.00', '12000.00', '2000.00', '3000.00', '21000.00', '2024-11-01', '2024-11-30', '2024-12-05 21:15:19'),
(3, '14316158', '24021.00', '4500.00', '2000.00', '1500.00', '9000.00', '2000.00', '2250.00', '18771.00', '2024-11-01', '2024-11-30', '2024-12-05 21:15:19'),
(7, '12218834', '27114.00', '4500.00', '2000.00', '1500.00', '9000.00', '2000.00', '2250.00', '21864.00', '2024-12-01', '2024-12-31', '2024-12-05 22:40:25'),
(8, '12315825', '25521.00', '4500.00', '2000.00', '1500.00', '9000.00', '2000.00', '2250.00', '20271.00', '2024-10-01', '2024-10-31', '2024-12-05 22:44:50');

-- --------------------------------------------------------

--
-- Table structure for table `position`
--

CREATE TABLE `position` (
  `position` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `department` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `position`
--

INSERT INTO `position` (`position`, `department`) VALUES
('Accountant', 'Finance'),
('Back End Developer', 'Technology'),
('Brand Developer', 'Marketing'),
('CEO', 'Executive'),
('CFO', 'Executive'),
('CMO', 'Executive'),
('COO', 'Executive'),
('CTO', 'Executive'),
('Cyber Security', 'Technology'),
('Delivery Driver', 'Operations'),
('Factory Worker', 'Operations'),
('Financial Analyst', 'Finance'),
('Front End Developer', 'Technology'),
('Full Stack Developer', 'Technology'),
('Health & Safety Officer', 'Operations'),
('Industry Researcher', 'Marketing'),
('Junior Developer', 'Technology'),
('PA', 'Executive'),
('Product Designer', 'Marketing');

-- --------------------------------------------------------

--
-- Table structure for table `terminated`
--

CREATE TABLE `terminated` (
  `terminated_id` int NOT NULL,
  `id` varchar(10) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `position` varchar(255) DEFAULT NULL,
  `salary` decimal(10,2) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `office` varchar(100) DEFAULT NULL,
  `home_address` varchar(100) DEFAULT NULL,
  `hired_date` date DEFAULT NULL,
  `contract` varchar(20) DEFAULT NULL,
  `nin` varchar(20) DEFAULT NULL,
  `deleter_id` varchar(10) DEFAULT NULL,
  `delete_date` date DEFAULT NULL,
  `delete_time` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `terminated`
--

INSERT INTO `terminated` (`terminated_id`, `id`, `name`, `position`, `salary`, `email`, `dob`, `office`, `home_address`, `hired_date`, `contract`, `nin`, `deleter_id`, `delete_date`, `delete_time`) VALUES
(1, '96409683', 'sb', 'CTO', '20.00', '123@gmail.com', '2002-12-12', 'England North Distribution Centre', 'Manchester', '2023-11-01', 'Full-Time', '123', '11123211', '2024-12-05', '2024-12-05 18:43:41'),
(2, '42698768', 'Zihan Yue', 'COO', '150.00', '1764741747@qq.com', '2002-12-02', 'Kilburn Building', '58 The Quadrangle', '2024-11-01', 'Internship', 'WCNMLGB66', '11123211', '2024-12-05', '2024-12-05 21:54:33');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `emergency`
--
ALTER TABLE `emergency`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`id`),
  ADD KEY `name` (`name`),
  ADD KEY `fk_position` (`position`);

--
-- Indexes for table `leave`
--
ALTER TABLE `leave`
  ADD PRIMARY KEY (`leave_id`);

--
-- Indexes for table `payroll`
--
ALTER TABLE `payroll`
  ADD PRIMARY KEY (`payroll_id`),
  ADD KEY `id` (`id`);

--
-- Indexes for table `position`
--
ALTER TABLE `position`
  ADD PRIMARY KEY (`position`);

--
-- Indexes for table `terminated`
--
ALTER TABLE `terminated`
  ADD PRIMARY KEY (`terminated_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `leave`
--
ALTER TABLE `leave`
  MODIFY `leave_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `payroll`
--
ALTER TABLE `payroll`
  MODIFY `payroll_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `terminated`
--
ALTER TABLE `terminated`
  MODIFY `terminated_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `employees`
--
ALTER TABLE `employees`
  ADD CONSTRAINT `fk_position` FOREIGN KEY (`position`) REFERENCES `position` (`position`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `payroll`
--
ALTER TABLE `payroll`
  ADD CONSTRAINT `payroll_ibfk_1` FOREIGN KEY (`id`) REFERENCES `employees` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
