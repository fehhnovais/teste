const Progresso = require('../models/Progresso');

class ProgressoController {

  async store(req, res) {

    try {

      const progresso = await Progresso.create(req.body);

      return res.status(201).json(progresso);

    } catch (error) {

      return res.status(500).json({
        error: error.message
      });

    }

  }

  async index(req, res) {

    try {

      const progressos = await Progresso.findAll({
        where: {
          aluno_id: req.params.id
        }
      });

      return res.json(progressos);

    } catch (error) {

      return res.status(500).json({
        error: error.message
      });

    }

  }

}

module.exports = new ProgressoController();