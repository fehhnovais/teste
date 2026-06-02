const Aluno = require('../models/Aluno');

class AlunoController {

  async store(req, res) {

    try {

      const aluno = await Aluno.create(req.body);

      return res.status(201).json(aluno);

    } catch (error) {

      return res.status(500).json({
        error: error.message
      });

    }

  }

  async index(req, res) {

    try {

      const alunos = await Aluno.findAll();

      return res.json(alunos);

    } catch (error) {

      return res.status(500).json({
        error: error.message
      });

    }

  }

  async show(req, res) {

    try {

      const aluno = await Aluno.findByPk(req.params.id);

      return res.json(aluno);

    } catch (error) {

      return res.status(500).json({
        error: error.message
      });

    }

  }

  async update(req, res) {

    try {

      const aluno = await Aluno.findByPk(req.params.id);

      await aluno.update(req.body);

      return res.json(aluno);

    } catch (error) {

      return res.status(500).json({
        error: error.message
      });

    }

  }

  async delete(req, res) {

    try {

      const aluno = await Aluno.findByPk(req.params.id);

      await aluno.destroy();

      return res.json({
        message: 'Aluno removido com sucesso'
      });

    } catch (error) {

      return res.status(500).json({
        error: error.message
      });

    }

  }

}

module.exports = new AlunoController();