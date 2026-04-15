-- Criação das tabelas

CREATE TABLE aluno (
    id_aluno INT PRIMARY KEY,
    nome VARCHAR(100),
    cpf VARCHAR(14) UNIQUE,
    email VARCHAR(100)
);

CREATE TABLE professor (
    id_professor INT PRIMARY KEY,
    nome VARCHAR(100),
    especialidade VARCHAR(100)
);

CREATE TABLE turma (
    id_turma INT PRIMARY KEY,
    periodo VARCHAR(50),
    semestre VARCHAR(20)
);

CREATE TABLE disciplina (
    id_disciplina INT PRIMARY KEY,
    nome VARCHAR(100),
    carga_horaria INT,
    id_professor INT,
    id_turma INT,
    FOREIGN KEY (id_professor) REFERENCES professor(id_professor),
    FOREIGN KEY (id_turma) REFERENCES turma(id_turma)
);

CREATE TABLE matricula (
    id_aluno INT,
    id_disciplina INT,
    nota DECIMAL(5,2),
    frequencia DECIMAL(5,2),
    PRIMARY KEY (id_aluno, id_disciplina),
    FOREIGN KEY (id_aluno) REFERENCES aluno(id_aluno),
    FOREIGN KEY (id_disciplina) REFERENCES disciplina(id_disciplina)
);
