CREATE INDEX idx_usuario_email
ON usuario_gym(email);

CREATE INDEX idx_treino_aluno
ON treinos_gym(aluno_id);

CREATE INDEX idx_historico_data
ON historico_gym(data_execucao);

CREATE INDEX idx_progresso_aluno
ON progresso_gym(aluno_id);

CREATE INDEX idx_exercicio_grupo
ON exercicios_gym(grupo_muscular);