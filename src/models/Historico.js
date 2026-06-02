const { Model, DataTypes } = require('sequelize');

class Historico extends Model {

  static init(sequelize) {

    super.init({

      aluno_id: DataTypes.INTEGER,

      treino_id: DataTypes.INTEGER,

      data_execucao: DataTypes.DATE,

      observacoes: DataTypes.TEXT

    }, {
      sequelize,
      tableName: 'historico'
    });

    return this;
  }
}

module.exports = Historico;