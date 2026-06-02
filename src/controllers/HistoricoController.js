const Historico = require('../models/Historico');

class HistoricoController {

  async store(req, res) {

    try {

      const historico = await Historico.create(req.body);

      return res.status(201).json(historico);

    } catch (error) {

      return res.status(500).json({
        error: error.message
      });

    }

  }

  async index(req, res) {

    try {

      const historicos = await Historico.findAll({
        where: {
          aluno_id: req.params.id
        }
      });

      return res.json(historicos);

    } catch (error) {

      return res.status(500).json({
        error: error.message
      });

    }

  }

}

module.exports = new HistoricoController();