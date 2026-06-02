const Usuario = require('../models/Usuario');
const jwt = require('jsonwebtoken');

class UsuarioController {

  async store(req, res) {

    try {

      const usuario = await Usuario.create(req.body);

      return res.status(201).json({
        id: usuario.id,
        nome: usuario.nome,
        email: usuario.email,
        tipo: usuario.tipo
      });

    } catch (error) {

      return res.status(500).json({
        error: error.message
      });

    }

  }

  async login(req, res) {

    const { email, senha } = req.body;

    try {

      const usuario = await Usuario.findOne({
        where: { email }
      });

      if (!usuario) {

        return res.status(404).json({
          error: 'Usuário não encontrado'
        });

      }

      const senhaValida =
        await usuario.checkPassword(senha);

      if (!senhaValida) {

        return res.status(401).json({
          error: 'Senha inválida'
        });

      }

      const token = jwt.sign(
        {
          id: usuario.id
        },
        process.env.JWT_SECRET,
        {
          expiresIn: '7d'
        }
      );

      return res.json({
        usuario: {
          id: usuario.id,
          nome: usuario.nome,
          email: usuario.email,
          tipo: usuario.tipo
        },
        token
      });

    } catch (error) {

      return res.status(500).json({
        error: error.message
      });

    }

  }

}

module.exports = new UsuarioController();