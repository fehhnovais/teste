SELECT COUNT(*) FROM alunos_gym;
SELECT COUNT(*) FROM exercicios_gym;
SELECT COUNT(*) FROM treinos_gym;
SELECT COUNT(*) FROM treino_exercicios_gym;
SELECT COUNT(*) FROM historico_gym;
SELECT COUNT(*) FROM progresso_gym;

SELECT
    t.id,
    t.nome AS treino,
    a.nome AS aluno
FROM treinos_gym t
INNER JOIN alunos_gym a
ON a.id = t.aluno_id;

SELECT
    t.nome AS treino,
    e.nome AS exercicio,
    te.series,
    te.repeticoes,
    te.carga
FROM treino_exercicios_gym te
INNER JOIN treinos_gym t
ON t.id = te.treino_id
INNER JOIN exercicios_gym e
ON e.id = te.exercicio_id;

SELECT * FROM usuario_gym;

SELECT
t.nome,
COUNT(te.exercicio_id)
FROM treinos_gym t
JOIN treino_exercicios_gym te
ON te.treino_id = t.id
GROUP BY t.nome;

SELECT
a.nome,
COUNT(h.id)
FROM alunos_gym a
JOIN historico_gym h
ON h.aluno_id = a.id
GROUP BY a.nome;

SELECT AVG(peso)
FROM alunos_gym;

SELECT
objetivo,
COUNT(*)
FROM alunos_gym
GROUP BY objetivo;

SELECT
a.nome,
p.peso,
p.percentual_gordura,
p.data_registro
FROM progresso_gym p
JOIN alunos_gym a
ON a.id = p.aluno_id
ORDER BY p.data_registro DESC;