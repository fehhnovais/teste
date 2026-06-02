const Treino = require('../models/Treino');

class TreinoController {

  async store(req, res) {

    try {

      const treino = await Treino.create(req.body);

      return res.status(201).json(treino);

    } catch (error) {

      return res.status(500).json({
        error: error.message
      });

    }

  }

  async index(req, res) {

    try {

      const treinos = await Treino.findAll();

      return res.json(treinos);

    } catch (error) {

      return res.status(500).json({
        error: error.message
      });

    }

  }

  async show(req, res) {

    try {

      const treino = await Treino.findByPk(req.params.id);

      return res.json(treino);

    } catch (error) {

      return res.status(500).json({
        error: error.message
      });

    }

  }

  async update(req, res) {

    try {

      const treino = await Treino.findByPk(req.params.id);

      await treino.update(req.body);

      return res.json(treino);

    } catch (error) {

      return res.status(500).json({
        error: error.message
      });

    }

  }

  async delete(req, res) {

    try {

      const treino = await Treino.findByPk(req.params.id);

      await treino.destroy();

      return res.json({
        message: 'Treino removido com sucesso'
      });

    } catch (error) {

      return res.status(500).json({
        error: error.message
      });

    }

  }

}

module.exports = new TreinoController();