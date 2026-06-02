const Sequelize = require('sequelize');

const dbConfig = require('../config/database');

const Usuario = require('../models/Usuario');
const Aluno = require('../models/Aluno');
const Exercicio = require('../models/Exercicio');
const Treino = require('../models/Treino');
const TreinoExercicio = require('../models/TreinoExercicio');
const Historico = require('../models/Historico');
const Progresso = require('../models/Progresso');

const connection = new Sequelize(dbConfig);

Usuario.init(connection);
Aluno.init(connection);
Exercicio.init(connection);
Treino.init(connection);
TreinoExercicio.init(connection);
Historico.init(connection);
Progresso.init(connection);

module.exports = connection;