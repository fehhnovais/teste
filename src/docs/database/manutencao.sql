SELECT
    treino_id,
    exercicio_id,
    COUNT(*)
FROM treino_exercicios_gym
GROUP BY treino_id, exercicio_id
HAVING COUNT(*) > 1;

SELECT *
FROM treino_exercicios_gym
WHERE treino_id = 1
AND exercicio_id = 1;

DELETE FROM treino_exercicios_gym
WHERE id IN (
    SELECT id
    FROM (
        SELECT id,
               ROW_NUMBER() OVER (
                   PARTITION BY treino_id, exercicio_id
                   ORDER BY id
               ) AS rn
        FROM treino_exercicios_gym
    ) t
    WHERE rn > 1
);