
INSERT INTO usuario_gym (nome,email,senha,tipo) VALUES
('Fernanda Rosa','fernanda1@email.com','123456','admin'),
('Carlos Silva','carlos2@email.com','123456','trainer'),
('Ana Souza','ana3@email.com','123456','trainer'),
('Pedro Lima','pedro4@email.com','123456','trainer'),
('Julia Santos','julia5@email.com','123456','admin'),
('Marcos Alves','marcos6@email.com','123456','trainer'),
('Paula Costa','paula7@email.com','123456','trainer'),
('Rafael Gomes','rafael8@email.com','123456','trainer'),
('Camila Rocha','camila9@email.com','123456','admin'),
('Bruno Dias','bruno10@email.com','123456','trainer'),
('Bianca Reis','bianca11@email.com','123456','trainer'),
('Felipe Melo','felipe12@email.com','123456','trainer'),
('Amanda Luz','amanda13@email.com','123456','admin'),
('Lucas Prado','lucas14@email.com','123456','trainer'),
('Patricia Moraes','patricia15@email.com','123456','trainer'),
('Tiago Martins','tiago16@email.com','123456','trainer'),
('Vanessa Ribeiro','vanessa17@email.com','123456','admin'),
('João Pedro','joao18@email.com','123456','trainer'),
('Larissa Nunes','larissa19@email.com','123456','trainer'),
('Eduardo Pinto','eduardo20@email.com','123456','trainer');


INSERT INTO exercicios_gym
(nome,grupo_muscular,descricao)
VALUES
(
'Supino Reto',
'Peitoral',
'Exercício para peito'
);

INSERT INTO alunos_gym
(nome,email,idade,peso,altura,objetivo)
VALUES
('Aluno 1','aluno1@email.com',21,75,1.75,'Hipertrofia'),
('Aluno 2','aluno2@email.com',22,70,1.70,'Emagrecimento'),
('Aluno 3','aluno3@email.com',23,82,1.80,'Hipertrofia'),
('Aluno 4','aluno4@email.com',24,68,1.68,'Condicionamento'),
('Aluno 5','aluno5@email.com',25,90,1.82,'Emagrecimento'),
('Aluno 6','aluno6@email.com',26,72,1.72,'Hipertrofia'),
('Aluno 7','aluno7@email.com',27,65,1.65,'Condicionamento'),
('Aluno 8','aluno8@email.com',28,85,1.83,'Hipertrofia'),
('Aluno 9','aluno9@email.com',29,78,1.78,'Emagrecimento'),
('Aluno 10','aluno10@email.com',30,74,1.74,'Hipertrofia'),
('Aluno 11','aluno11@email.com',31,80,1.81,'Hipertrofia'),
('Aluno 12','aluno12@email.com',22,69,1.69,'Condicionamento'),
('Aluno 13','aluno13@email.com',23,71,1.73,'Hipertrofia'),
('Aluno 14','aluno14@email.com',24,88,1.85,'Emagrecimento'),
('Aluno 15','aluno15@email.com',25,66,1.66,'Condicionamento'),
('Aluno 16','aluno16@email.com',26,79,1.79,'Hipertrofia'),
('Aluno 17','aluno17@email.com',27,77,1.77,'Hipertrofia'),
('Aluno 18','aluno18@email.com',28,73,1.71,'Emagrecimento'),
('Aluno 19','aluno19@email.com',29,84,1.84,'Hipertrofia'),
('Aluno 20','aluno20@email.com',30,70,1.70,'Condicionamento');

INSERT INTO exercicios_gym
(nome,grupo_muscular,descricao)
VALUES
(
'Agachamento',
'Pernas',
'Exercício para pernas'
);

INSERT INTO exercicios_gym
(nome,grupo_muscular,descricao)
VALUES
('Supino Reto','Peitoral','Peito'),
('Supino Inclinado','Peitoral','Peito superior'),
('Crucifixo','Peitoral','Isolamento'),
('Agachamento','Pernas','Quadríceps'),
('Leg Press','Pernas','Pernas'),
('Cadeira Extensora','Pernas','Quadríceps'),
('Mesa Flexora','Pernas','Posterior'),
('Rosca Direta','Bíceps','Bíceps'),
('Rosca Martelo','Bíceps','Antebraço'),
('Tríceps Pulley','Tríceps','Tríceps'),
('Tríceps Francês','Tríceps','Tríceps'),
('Desenvolvimento','Ombro','Ombros'),
('Elevação Lateral','Ombro','Ombros'),
('Remada Curvada','Costas','Costas'),
('Puxada Frontal','Costas','Costas'),
('Barra Fixa','Costas','Costas'),
('Abdominal Supra','Abdômen','Core'),
('Prancha','Abdômen','Core'),
('Panturrilha em Pé','Panturrilha','Panturrilha'),
('Stiff','Posterior','Posterior');


INSERT INTO treinos_gym
(aluno_id,nome,descricao)
VALUES
(
1,
'Treino A',
'Peito e Pernas'
);

INSERT INTO treinos_gym
(aluno_id,nome,descricao)
VALUES
(1,'Treino A','Peito e Tríceps'),
(2,'Treino A','Peito e Tríceps'),
(3,'Treino B','Costas e Bíceps'),
(4,'Treino C','Pernas'),
(5,'Treino D','Ombros'),
(6,'Treino A','Peito'),
(7,'Treino B','Costas'),
(8,'Treino C','Pernas'),
(9,'Treino D','Ombros'),
(10,'Treino A','Peito'),
(11,'Treino B','Costas'),
(12,'Treino C','Pernas'),
(13,'Treino D','Ombros'),
(14,'Treino A','Peito'),
(15,'Treino B','Costas'),
(16,'Treino C','Pernas'),
(17,'Treino D','Ombros'),
(18,'Treino A','Peito'),
(19,'Treino B','Costas'),
(20,'Treino C','Pernas');

INSERT INTO treino_exercicios_gym
(
treino_id,
exercicio_id,
series,
repeticoes,
carga
)
VALUES
(
1,
1,
4,
12,
40
);


INSERT INTO treino_exercicios_gym
(treino_id,exercicio_id,series,repeticoes,carga)
VALUES
(1,1,4,12,40),
(1,10,4,12,25),
(2,2,4,10,45),
(3,14,4,12,50),
(4,4,4,15,80),
(5,12,4,12,20),
(6,3,3,15,15),
(7,15,4,12,55),
(8,5,4,12,120),
(9,13,4,15,12),
(10,1,4,12,42),
(11,16,3,10,0),
(12,6,4,15,35),
(13,12,4,12,22),
(14,2,4,10,47),
(15,14,4,12,52),
(16,20,4,12,60),
(17,13,4,15,14),
(18,3,3,15,18),
(19,15,4,12,58);


INSERT INTO historico_gym
(aluno_id,treino_id,data_execucao,observacoes)
VALUES
(1,1,'2026-05-01','Concluído'),
(2,2,'2026-05-02','Concluído'),
(3,3,'2026-05-03','Concluído'),
(4,4,'2026-05-04','Concluído'),
(5,5,'2026-05-05','Concluído'),
(6,6,'2026-05-06','Concluído'),
(7,7,'2026-05-07','Concluído'),
(8,8,'2026-05-08','Concluído'),
(9,9,'2026-05-09','Concluído'),
(10,10,'2026-05-10','Concluído'),
(11,11,'2026-05-11','Concluído'),
(12,12,'2026-05-12','Concluído'),
(13,13,'2026-05-13','Concluído'),
(14,14,'2026-05-14','Concluído'),
(15,15,'2026-05-15','Concluído'),
(16,16,'2026-05-16','Concluído'),
(17,17,'2026-05-17','Concluído'),
(18,18,'2026-05-18','Concluído'),
(19,19,'2026-05-19','Concluído'),
(20,20,'2026-05-20','Concluído');


INSERT INTO progresso_gym
(aluno_id,peso,percentual_gordura,data_registro)
VALUES
(1,74.5,18.0,'2026-05-01'),
(2,69.0,20.0,'2026-05-02'),
(3,81.0,16.0,'2026-05-03'),
(4,67.0,22.0,'2026-05-04'),
(5,88.0,24.0,'2026-05-05'),
(6,71.0,19.0,'2026-05-06'),
(7,64.0,23.0,'2026-05-07'),
(8,84.0,17.0,'2026-05-08'),
(9,77.0,21.0,'2026-05-09'),
(10,73.0,18.0,'2026-05-10'),
(11,79.0,17.0,'2026-05-11'),
(12,68.0,20.0,'2026-05-12'),
(13,70.0,19.0,'2026-05-13'),
(14,87.0,25.0,'2026-05-14'),
(15,65.0,22.0,'2026-05-15'),
(16,78.0,18.0,'2026-05-16'),
(17,76.0,17.0,'2026-05-17'),
(18,72.0,21.0,'2026-05-18'),
(19,83.0,16.0,'2026-05-19'),
(20,69.0,22.0,'2026-05-20');
