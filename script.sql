--1
CREATE TABLE students_performance (
    id SERIAL PRIMARY KEY,
    salary INT,
    mother_edu INT,
    father_edu INT,
    prep_study INT,
    prep_exam INT,
    grade INT
);


--2
DROP PROCEDURE IF EXISTS aluno_aprovado_phd;

CREATE OR REPLACE PROCEDURE aluno_aprovado_phd()
LANGUAGE plpgsql
AS $$
DECLARE
	alunos INT;
BEGIN
    SELECT COUNT(*) INTO alunos FROM students_performance WHERE mother_edu = 6 AND father_edu = 6 AND grade >= 1;
	RAISE NOTICE 'Os alunos aprovados são %', alunos;
END;
$$;

CALL aluno_aprovado_phd();

--3
DROP PROCEDURE IF EXISTS aluno_aprovado_estudam_sozinho;

CREATE OR REPLACE PROCEDURE aluno_aprovado_estudam_sozinho(OUT quantidade INT)
LANGUAGE plpgsql
AS $$
BEGIN
    SELECT COUNT(*) INTO quantidade FROM students_performance WHERE prep_study = 1 AND grade >= 1;
END;
$$;

-- colocando em execução
DO $$
DECLARE
    v_quantidade INT;
BEGIN
    CALL aluno_aprovado_estudam_sozinho(v_quantidade);
    RAISE NOTICE 'Quantidade dos alunos aprovados que estudam sozinhos são: %', v_quantidade;
END;
$$;

--4
DROP PROCEDURE IF EXISTS alunos_salario_estudo;

CREATE OR REPLACE PROCEDURE alunos_salario_estudo()
LANGUAGE plpgsql
AS $$
DECLARE
    alunos INT;
BEGIN
    SELECT COUNT(*) INTO alunos FROM students_performance WHERE salary = 5 AND prep_exam = 2;

    RAISE NOTICE 'Alunos com salario acima de 410 que estudam: %', alunos;
END;
$$;

CALL alunos_salario_estudo();
