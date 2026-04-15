-- Listar alunos por disciplina
SELECT 
    a.nome AS aluno,
    d.nome AS disciplina
FROM matricula m
JOIN aluno a ON m.id_aluno = a.id_aluno
JOIN disciplina d ON m.id_disciplina = d.id_disciplina;

-- Professores responsáveis por disciplina
SELECT 
    d.nome AS disciplina,
    p.nome AS professor
FROM disciplina d
JOIN professor p ON d.id_professor = p.id_professor;

-- Desempenho dos alunos
SELECT 
    a.nome AS aluno,
    d.nome AS disciplina,
    m.nota,
    m.frequencia
FROM matricula m
JOIN aluno a ON m.id_aluno = a.id_aluno
JOIN disciplina d ON m.id_disciplina = d.id_disciplina;
