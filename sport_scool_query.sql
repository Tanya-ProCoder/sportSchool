SELECT * FROM Students;
SELECT * FROM Parents;
SELECT name FROM Coaches;
SELECT type_of_sport FROM Group_class;
SELECT * FROM Schedule;

SELECT name, transfer_date
FROM Students
WHERE group_id IN (SELECT group_id FROM Group_class WHERE type_of_sport = 'Футбол');

DELIMITER //
CREATE TRIGGER prevent_student_delete
BEFORE DELETE ON Students
FOR EACH ROW
BEGIN

    SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Удаление пользователей запрещено!!!';
END //

DELETE FROM Students WHERE student_id = 1;


SELECT Students.name, Sports_category.category
FROM Students
INNER JOIN Sports_category ON Students.student_id = Sports_category.student_id;

SELECT Students.name, Parents.name
FROM Students
INNER JOIN Parents ON Students.parent_id = Parents.parent_id;

SELECT Coaches.name, Group_class.type_of_sport
FROM Coaches
LEFT JOIN Group_class ON Coaches.coach_id = Group_class.coach_id;

SELECT Coaches.name, Group_class.name
FROM Coaches
RIGHT JOIN Group_class ON Coaches.coach_id = Group_class.coach_id;

SELECT Group_class.name, COUNT(Students.student_id) AS Student_count
FROM Group_class
LEFT JOIN Students ON Group_class.group_id = Students.group_id
GROUP BY Group_class.name;

SELECT COUNT(*) AS Student FROM Students;

SELECT SUM(quantity) FROM Inventory;

SELECT MAX(duration) FROM Schedule;

SELECT MIN(birth_day) FROM Students;

SELECT gender, COUNT(*) AS gender_count
FROM Students
GROUP BY gender;