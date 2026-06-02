ALTER TABLE treino_exercicios_gym
ADD CONSTRAINT uq_treino_exercicio
UNIQUE (treino_id, exercicio_id);

ALTER TABLE treino_exercicios_gym
ADD CONSTRAINT chk_series
CHECK (series > 0);

ALTER TABLE treino_exercicios_gym
ADD CONSTRAINT chk_repeticoes
CHECK (repeticoes > 0);

ALTER TABLE treino_exercicios_gym
ADD CONSTRAINT chk_carga
CHECK (carga >= 0);

ALTER TABLE alunos_gym
ADD CONSTRAINT chk_idade
CHECK (idade >= 12 AND idade <= 100);

ALTER TABLE alunos_gym
ADD CONSTRAINT chk_peso
CHECK (peso > 0);

ALTER TABLE alunos_gym
ADD CONSTRAINT chk_altura
CHECK (altura > 0);

ALTER TABLE progresso_gym
ADD CONSTRAINT chk_gordura
CHECK (
    percentual_gordura >= 0
    AND percentual_gordura <= 100
);