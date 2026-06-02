const { Model, DataTypes } = require('sequelize');

const bcrypt = require('bcrypt');

class Usuario extends Model {

  static init(sequelize) {

    super.init({
      nome: DataTypes.STRING,

      email: DataTypes.STRING,

      senha: DataTypes.STRING,

      tipo: DataTypes.STRING

    }, {
      sequelize
    });

    this.addHook('beforeSave', async usuario => {

      if (usuario.senha) {

        usuario.senha = await bcrypt.hash(
          usuario.senha,
          8
        );
      }
    });

    return this;
  }

  checkPassword(senha) {

    return bcrypt.compare(
      senha,
      this.senha
    );
  }
}

module.exports = Usuario;