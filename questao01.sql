-- Q1

CREATE PROCEDURE student_grade_points(IN p_grade VARCHAR(2))
BEGIN
    SELECT s.name        AS nome_estudante,
           s.dept_name   AS departamento_estudante,
           c.title       AS titulo_curso,
           c.dept_name   AS departamento_curso,
           t.semester    AS semestre,
           t.year        AS ano,
           t.grade       AS pontuacao_alfanumerica,
           CASE t.grade
               WHEN 'A+' THEN 4.0
               WHEN 'A'  THEN 4.0
               WHEN 'A-' THEN 3.7
               WHEN 'B+' THEN 3.3
               WHEN 'B'  THEN 3.0
               WHEN 'B-' THEN 2.7
               WHEN 'C+' THEN 2.3
               WHEN 'C'  THEN 2.0
               WHEN 'C-' THEN 1.7
               WHEN 'D+' THEN 1.3
               WHEN 'D'  THEN 1.0
               WHEN 'D-' THEN 0.7
               WHEN 'F'  THEN 0.0
               ELSE NULL
           END           AS pontuacao_numerica
    FROM student s
    JOIN takes t   ON s.ID = t.ID
    JOIN course c  ON t.course_id = c.course_id
    WHERE t.grade = p_grade;
END;

-- Q2

CREATE FUNCTION dbo.return_instructor_location(@instructor_name VARCHAR(50))
RETURNS TABLE
AS
RETURN
(
    SELECT i.name       AS nome_instrutor,
           c.title      AS curso_ministrado,
           t.semester    AS semestre,
           t.year        AS ano,
           s.building    AS predio,
           s.room_number AS numero_sala
    FROM instructor i
    JOIN teaches t  ON i.ID = t.ID
    JOIN course c   ON t.course_id = c.course_id
    JOIN section s  ON t.course_id = s.course_id
                   AND t.sec_id    = s.sec_id
                   AND t.semester  = s.semester
                   AND t.year      = s.year
    WHERE i.name = @instructor_name
);
