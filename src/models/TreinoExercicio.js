const { Model, DataTypes } = require('sequelize');

class TreinoExercicio extends Model {

  static init(sequelize) {

    super.init({

      treino_id: DataTypes.INTEGER,

      exercicio_id: DataTypes.INTEGER,

      series: DataTypes.INTEGER,

      repeticoes: DataTypes.INTEGER,

      carga: DataTypes.DECIMAL

    }, {
      sequelize,
      tableName: 'treino_exercicios'
    });

    return this;
  }
}

module.exports = TreinoExercicio;