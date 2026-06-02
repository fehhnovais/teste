CREATE DATABASE gymflow;

CREATE TABLE usuario_gym (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    senha VARCHAR(255) NOT NULL,
    tipo VARCHAR(30) DEFAULT 'trainer',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE alunos_gym (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE,
    idade INTEGER,
    peso DECIMAL(5,2),
    altura DECIMAL(4,2),
    objetivo VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE exercicios_gym (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    grupo_muscular VARCHAR(100),
    descricao TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE treinos_gym (
    id SERIAL PRIMARY KEY,
    aluno_id INTEGER NOT NULL,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_treino_aluno
    FOREIGN KEY (aluno_id)
    REFERENCES alunos_gym(id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

CREATE TABLE treino_exercicios_gym (
    id SERIAL PRIMARY KEY,
    treino_id INTEGER NOT NULL,
    exercicio_id INTEGER NOT NULL,
    series INTEGER,
    repeticoes INTEGER,
    carga DECIMAL(6,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_te_treino
    FOREIGN KEY (treino_id)
    REFERENCES treinos_gym(id)
    ON DELETE CASCADE
    ON UPDATE CASCADE,

    CONSTRAINT fk_te_exercicio
    FOREIGN KEY (exercicio_id)
    REFERENCES exercicios_gym(id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

CREATE TABLE historico_gym (
    id SERIAL PRIMARY KEY,
    aluno_id INTEGER NOT NULL,
    treino_id INTEGER NOT NULL,
    data_execucao DATE,
    observacoes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_hist_aluno
    FOREIGN KEY (aluno_id)
    REFERENCES alunos_gym(id)
    ON DELETE CASCADE
    ON UPDATE CASCADE,

    CONSTRAINT fk_hist_treino
    FOREIGN KEY (treino_id)
    REFERENCES treinos_gym(id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

CREATE TABLE progresso_gym (
    id SERIAL PRIMARY KEY,
    aluno_id INTEGER NOT NULL,
    peso DECIMAL(5,2),
    percentual_gordura DECIMAL(5,2),
    data_registro DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_progresso_aluno
    FOREIGN KEY (aluno_id)
    REFERENCES alunos_gym(id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);