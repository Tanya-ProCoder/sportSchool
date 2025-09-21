CREATE DATABASE Sport_schooldb;

USE Sport_schooldb;

CREATE TABLE Coaches(
coach_id INTEGER PRIMARY KEY AUTO_INCREMENT,
name TEXT,
birth_day DATE,
phone VARCHAR(20) UNIQUE NOT NULL,
specialization TEXT);

INSERT INTO Coaches(coach_id, name, birth_day, phone, specialization) VALUES
(1, 'Гурьев Богдан Леонидович', '1991-09-24', '+79284471525', 'Футбол'),
(2, 'Белоусов Егор Валерьевич', '1995-11-19', '+79356517053', 'Гребля'),
(3, 'Лебедева Есения Данииловна', '1985-06-07', '+79185232527', 'Плавание'),
(4, 'Афанасьева Злата Тимофеевна', '1979-03-12', '+79453654187', 'Художественная гимнастика');

CREATE TABLE Group_class(
group_id INTEGER PRIMARY KEY AUTO_INCREMENT,
name TEXT,
coach_id INTEGER,
type_of_sport TEXT,
level TEXT,
FOREIGN KEY (coach_id) REFERENCES Coaches(coach_id));

INSERT INTO Group_class(group_id, name, coach_id, type_of_sport, level) VALUES
(1, 'Футбол (юниоры 10-12 лет)', 1, 'Футбол', 'Средний'),
(2, 'Гребля (юноши)', 2, 'Гребля', 'Продвинутый'),
(3, 'Плавание (смешанная группа)', 3, 'Плавание', 'Начинающий'),
(4, 'Художественная гимнастика (девушки)', 4, 'Художественная гимнастика', 'Продвинутый');

CREATE TABLE Parents(
parent_id INTEGER PRIMARY KEY AUTO_INCREMENT,
name TEXT,
phone VARCHAR(20) UNIQUE NOT NULL,
email VARCHAR(20) UNIQUE NOT NULL,
type_of_kinship TEXT);

INSERT INTO Parents(parent_id, name, phone, email, type_of_kinship) VALUES
(1, 'Рожкова Людмила Филатовна', '+79356472731', 'rogkova@mail.ru', 'Мать'),
(2, 'Попов Филат Евгеньевич', '+79186454721', 'filat@gmail.com', 'Отец'),
(3, 'Назаров Иван Степанович', '+79282534111', 'nazarov@inbox.ru', 'Отец'),
(4, 'Ефремова Оксана Сергеевна', '+79184273245', 'efremovaO@mail.ru', 'Мать'),
(5, 'Борисов Игнат Кириллович', '+79453650011', 'borisov@gmail.com', 'Отец'),
(6, 'Евсеев Станислав Георгиевич', '+79286451305', 'tasevseev@inbox.ru', 'Отец'),
(7, 'Никифорова Ярослава Александровна', '+79456237891', 'yaroslava@mail.ru', 'Мать'),
(8, 'Селезнёва Мария Михайловна', '+79189917853', 'elezneva@gmail.com', 'Мать'),
(9, 'Смирнов Николай Станиславович', '+79182474543', 'smirnov@inbox.ru', 'Отец'),
(10, 'Горшков Андрей Петрович', '+79454412047', 'andregorsh@mail.ru', 'Отец'),
(11, 'Лихачёва Карина Аркадьевна', '+79389715550', 'arinka@gmail.com', 'Мать'),
(12, 'Денисова Эмилия Васильевна', '+79189934342', 'denisova@inbox.ru', 'Мать'),
(13, 'Антонов Леонид Павлович', '+79294416562', 'leonid@mail.com', 'Отец'),
(14, 'Волков Тарас Семёнович', '+79182623537', 'taras@gmail.com', 'Отец');

CREATE TABLE Students(
student_id INTEGER PRIMARY KEY AUTO_INCREMENT,
name TEXT,
birth_day DATE,
gender ENUM('М', 'Ж'),
phone VARCHAR(20) UNIQUE NOT NULL,
transfer_date TEXT,
group_id INTEGER,
parent_id INTEGER,
FOREIGN KEY (group_id) REFERENCES Group_class(group_id),
FOREIGN KEY (parent_id) REFERENCES Parents(parent_id));

INSERT INTO Students(student_id, name, birth_day, gender, phone, transfer_date, group_id, parent_id) VALUES
(1, 'Рожков Илья Витальевич', '2012-03-31', 'М', '+74515400591', '2022-02-28', 2, 1),
(2, 'Попов Филипп Филатович', '2009-01-04', 'М', '+79932571928', '2018-07-24', 2, 2),
(3, 'Назаров Степан Иванович', '2012-09-13', 'М', '+70291894790', '2020-01-08', 2, 3),
(4, 'Ефремов Эльдар Артёмович', '2016-05-08', 'М', '+76834657140', '2021-12-27', 3, 4),
(5, 'Борисов Александр Игнатьевич', '2014-07-17', 'М', '+79183033231', '2020-09-30', 1, 5),
(6, 'Евсеев Вадим Станиславович', '2013-10-19', 'М', '+79450162252', '2021-12-15', 1, 6),
(7, 'Никифоров Евдоким Демьянович', '2014-03-23', 'М', '+79280927712', '2020-01-27', 1, 7),
(8, 'Селезнёв Митрофан Георгиевич', '2016-05-08', 'М', '+77959383183', '2023-10-12', 3, 8),
(9, 'Смирнова Арина Николаевна', '2017-10-05', 'Ж', '+76201725411', '2022-08-31', 3, 9),
(10, 'Рожкова Алина Витальевна', '2012-03-31', 'Ж', '+70436281241', '2018-01-20', 4, 1),
(11, 'Горшкова Николь Андреевна', '2018-12-09', 'Ж', '+79184617167', '2023-07-25', 3, 10),
(12, 'Лихачёва Любовь Владимировна', '2010-12-14', 'Ж', '+73028103247', '2016-02-17', 4, 11),
(13, 'Денисова Дарина Дмитриевна', '2011-03-26', 'Ж', '+79700635978', '2025-01-24', 4, 12),
(14, 'Антонова Елизавета Леонидовна', '2015-04-14', 'Ж', '+79181560273', '2024-12-13', 4, 13),
(15, 'Волкова Галина Тарасовна', '2019-06-11', 'Ж', '+79285794318', '2024-07-13', 3, 14);

CREATE TABLE Schedule(
schedule_id INTEGER PRIMARY KEY AUTO_INCREMENT,
group_id INTEGER,
day_of_week TEXT,
time TEXT,
duration INTEGER,
FOREIGN KEY (group_id) REFERENCES Group_class(group_id));

INSERT INTO Schedule(schedule_id, group_id, day_of_week, time, duration) VALUES
(1, 1, 'Пн, Ср, Пт', '17:00', 90),
(2, 2, 'Вт, Чт, Сб', '15:00', 60),
(3, 3, 'Пн, Ср, Пт', '11:00', 45),
(4, 4, 'Вт, Чт, Сб', '08:00', 120);

CREATE TABLE Competitions(
competition_id INTEGER PRIMARY KEY AUTO_INCREMENT,
name TEXT,
group_id INTEGER,
date DATE,
place TEXT,
FOREIGN KEY (group_id) REFERENCES Group_class(group_id));

INSERT INTO Competitions(competition_id, name, group_id, date, place) VALUES
(1, 'Турнир по футболу', 1, '2025-05-26', 'Стадион Юность'),
(2, 'Всероссийские соревнования по гребле', 2, '2024-07-13', 'Центр спортивной подготовки'),
(3, 'Олимпиала по гребле', 2, '2021-08-30', 'Олимпийский парк'),
(4, 'Первенство города по плаванию', 3, '2026-03-26', 'Бассейн Дельфин'),
(5, 'Чемпионат области по художественной гимнастике', 4, '2023-02-17', 'Стадион Юность'),
(6, 'Олимпиада по художественной гимнастике', 4, '2027-01-15', 'Олимпийский парк');

CREATE TABLE Inventory(
inventory_id INTEGER PRIMARY KEY AUTO_INCREMENT,
name TEXT,
quantity INTEGER,
group_id INTEGER,
FOREIGN KEY (group_id) REFERENCES Group_class(group_id));

INSERT INTO Inventory(inventory_id, name, quantity, group_id) VALUES
(1, 'Мяч футбольный', 10, 1),
(2, 'Спасательный жилет', 5, 2),
(3, 'Весло', 10, 2),
(4, 'Шапочка', 15, 3),
(5, 'Очки', 15, 3),
(6, 'Обруч', 20, 4),
(7, 'Скакалка', 7, 4),
(8, 'Лента', 15, 4);

CREATE TABLE Sports_category(
category_id INTEGER PRIMARY KEY AUTO_INCREMENT,
student_id INTEGER,
date_of_assignment DATE,
group_id INTEGER,
category TEXT,
FOREIGN KEY (group_id) REFERENCES Group_class(group_id),
FOREIGN KEY (student_id) REFERENCES Students(student_id));

INSERT INTO Sports_category(category_id, student_id, date_of_assignment, group_id, category) VALUES
(1, 1, '2022-08-17', 2, 'Первый юношеский разряд'),
(2, 2, '2019-06-21', 2, 'Третий спортивный разряд'),
(3, 3, '2019-03-05', 2, 'Второй юношеский разряд'),
(4, 4, '2022-04-14', 3, 'Третий юношеский разряд'),
(5, 5, '2020-10-01', 1, 'Третий спортивный разряд'),
(6, 6, '2021-04-17', 1, 'Второй спортивный разряд'),
(7, 7, '2020-05-24', 1, 'Первый спортивный разряд'),
(8, 8, null, 3, null),
(9, 9, null, 3, null),
(10, 10, '2018-01-25', 4, 'КМС'),
(11, 11, null, 3, null),
(12, 12, '2025-04-14', 4, 'КМС'),
(13, 13, '2025-03-24', 4, 'Первый спортивный разряд'),
(14, 14, '2025-03-24', 4, 'Первый спортивный разряд'),
(15, 15, null, 3, null);