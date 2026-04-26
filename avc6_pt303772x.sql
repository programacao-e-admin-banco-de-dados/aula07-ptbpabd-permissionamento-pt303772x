USE university;

-- Questão 01
GRANT SELECT ON dbo.instructor(ID)        TO [User_B];
GRANT SELECT ON dbo.instructor(name)      TO [User_B];
GRANT SELECT ON dbo.instructor(dept_name) TO [User_B];

GRANT SELECT ON dbo.takes(ID)        TO [User_B];
GRANT SELECT ON dbo.takes(course_id) TO [User_B];
GRANT SELECT ON dbo.takes(sec_id)    TO [User_B];
GRANT SELECT ON dbo.takes(semester)  TO [User_B];
GRANT SELECT ON dbo.takes(year)      TO [User_B];

-- Questão 02
GRANT SELECT ON dbo.section(course_id) TO [User_C];
GRANT SELECT ON dbo.section(sec_id)    TO [User_C];
GRANT SELECT ON dbo.section(semester)  TO [User_C];
GRANT SELECT ON dbo.section(year)      TO [User_C];

GRANT UPDATE ON dbo.section(course_id) TO [User_C];
GRANT UPDATE ON dbo.section(sec_id)    TO [User_C];
GRANT UPDATE ON dbo.section(semester)  TO [User_C];
GRANT UPDATE ON dbo.section(year)      TO [User_C];

-- Questão 03
GRANT SELECT ON dbo.instructor  TO [User_D];
GRANT SELECT ON dbo.student     TO [User_D];
GRANT SELECT ON dbo.grade_points TO [User_D];

-- Questão 04
CREATE OR ALTER VIEW dbo.vw_student_civil_eng AS
    SELECT * FROM dbo.student WHERE dept_name = 'Civil Eng.';

GRANT SELECT ON dbo.vw_student_civil_eng TO [User_E];

-- Questão 05
REVOKE SELECT ON dbo.vw_student_civil_eng FROM [User_E];

-- Questão 06
SELECT
    usr.name                             AS Usuario,
    dp.permission_name                   AS Permissao,
    dp.state_desc                        AS Estado,
    obj.name                             AS Objeto,
    ISNULL(col.name, '(tabela inteira)') AS Coluna
FROM
    sys.database_permissions dp
    JOIN sys.objects obj
        ON dp.major_id = obj.object_id
    JOIN sys.database_principals usr
        ON dp.grantee_principal_id = usr.principal_id
    LEFT JOIN sys.columns col
        ON dp.major_id = col.object_id
        AND dp.minor_id = col.column_id
WHERE
    usr.name IN ('User_A', 'User_B', 'User_C', 'User_D', 'User_E')
ORDER BY
    usr.name, obj.name, col.name;
