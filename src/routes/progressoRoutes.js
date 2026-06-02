const express = require('express');

const router = express.Router();

const ProgressoController = require('../controllers/ProgressoController');

router.post('/', ProgressoController.store);

router.get('/aluno/:id', ProgressoController.index);

module.exports = router;