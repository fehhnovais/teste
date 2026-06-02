const Exercicio = require('../models/Exercicio');

class ExercicioController {

  async store(req, res) {

    try {

      const exercicio = await Exercicio.create(req.body);

      return res.status(201).json(exercicio);

    } catch (error) {

      return res.status(500).json({
        error: error.message
      });

    }

  }

  async index(req, res) {

    try {

      const exercicios = await Exercicio.findAll();

      return res.json(exercicios);

    } catch (error) {

      return res.status(500).json({
        error: error.message
      });

    }

  }

  async show(req, res) {

    try {

      const exercicio = await Exercicio.findByPk(req.params.id);

      return res.json(exercicio);

    } catch (error) {

      return res.status(500).json({
        error: error.message
      });

    }

  }

  async update(req, res) {

    try {

      const exercicio = await Exercicio.findByPk(req.params.id);

      await exercicio.update(req.body);

      return res.json(exercicio);

    } catch (error) {

      return res.status(500).json({
        error: error.message
      });

    }

  }

  async delete(req, res) {

    try {

      const exercicio = await Exercicio.findByPk(req.params.id);

      await exercicio.destroy();

      return res.json({
        message: 'Exercício removido com sucesso'
      });

    } catch (error) {

      return res.status(500).json({
        error: error.message
      });

    }

  }

}

module.exports = new ExercicioController();