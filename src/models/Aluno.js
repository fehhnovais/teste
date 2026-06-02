const { Model, DataTypes } = require('sequelize');

class Aluno extends Model {

  static init(sequelize) {

    super.init({

      nome: DataTypes.STRING,
      email: DataTypes.STRING,
      idade: DataTypes.INTEGER,
      peso: DataTypes.DECIMAL,
      altura: DataTypes.DECIMAL,
      objetivo: DataTypes.STRING

    }, {
      sequelize,
      tableName: 'alunos_gym'
    });

    return this;
  }

  static associate(models) {

    this.hasMany(models.Treino, {
      foreignKey: 'aluno_id',
      as: 'treinos'
    });

  }
}

module.exports = Aluno;