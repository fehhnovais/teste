const express = require('express');
const router = express.Router();

const usuarioRoutes = require('./usuarioRoutes');
console.log('usuarios:', usuarioRoutes);

const alunoRoutes = require('./alunoRoutes');
console.log('alunos:', alunoRoutes);

const treinoRoutes = require('./treinoRoutes');
console.log('treinos:', treinoRoutes);

const exercicioRoutes = require('./exercicioRoutes');
console.log('exercicios:', exercicioRoutes);

const historicoRoutes = require('./historicoRoutes');
console.log('historico:', historicoRoutes);

const progressoRoutes = require('./progressoRoutes');
console.log('progresso:', progressoRoutes);

router.use('/usuarios', usuarioRoutes);
router.use('/alunos', alunoRoutes);
router.use('/treinos', treinoRoutes);
router.use('/exercicios', exercicioRoutes);
router.use('/historico', historicoRoutes);
router.use('/progresso', progressoRoutes);

module.exports = router;