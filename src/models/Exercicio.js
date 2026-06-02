const { Model, DataTypes } = require('sequelize');

class Exercicio extends Model {

  static init(sequelize) {

    super.init({

      nome: DataTypes.STRING,

      grupo_muscular: DataTypes.STRING,

      descricao: DataTypes.TEXT

    }, {
      sequelize,
      tableName: 'exercicios'
    });

    return this;
  }
}

module.exports = Exercicio;