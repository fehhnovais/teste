const { Model, DataTypes } = require('sequelize');

class Progresso extends Model {

  static init(sequelize) {

    super.init({

      aluno_id: DataTypes.INTEGER,

      peso: DataTypes.DECIMAL,

      percentual_gordura: DataTypes.DECIMAL,

      data_registro: DataTypes.DATE

    }, {
      sequelize,
      tableName: 'progresso'
    });

    return this;
  }
}

module.exports = Progresso;