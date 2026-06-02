const express = require('express');

const router = express.Router();

const HistoricoController = require('../controllers/HistoricoController');

router.post('/', HistoricoController.store);

router.get('/aluno/:id', HistoricoController.index);

module.exports = router;