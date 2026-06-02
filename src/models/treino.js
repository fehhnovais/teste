const { Model, DataTypes } = require('sequelize');

class Treino extends Model {

  static init(sequelize) {

    super.init({

      nome: DataTypes.STRING,

      descricao: DataTypes.TEXT,

      aluno_id: DataTypes.INTEGER

    }, {
      sequelize,
      tableName: 'treinos'
    });

    return this;
  }
}

module.exports = Treino;