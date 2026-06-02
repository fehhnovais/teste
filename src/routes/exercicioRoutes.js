const express = require('express');

const router = express.Router();

const ExercicioController = require('../controllers/ExercicioController');

router.post('/', ExercicioController.store);

router.get('/', ExercicioController.index);

router.get('/:id', ExercicioController.show);

router.put('/:id', ExercicioController.update);

router.delete('/:id', ExercicioController.delete);

module.exports = router;