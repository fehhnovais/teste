const express = require('express');

const router = express.Router();

const TreinoController = require('../controllers/TreinoController');

router.post('/', TreinoController.store);

router.get('/', TreinoController.index);

router.get('/:id', TreinoController.show);

router.put('/:id', TreinoController.update);

router.delete('/:id', TreinoController.delete);

module.exports = router;