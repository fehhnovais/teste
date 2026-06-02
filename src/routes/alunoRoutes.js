const express = require('express');
const router = express.Router();

const AlunoController = require('../controllers/AlunoController');

router.post('/', AlunoController.store);

router.get('/', AlunoController.index);

router.get('/:id', AlunoController.show);

router.put('/:id', AlunoController.update);

router.delete('/:id', AlunoController.delete);

module.exports = router;