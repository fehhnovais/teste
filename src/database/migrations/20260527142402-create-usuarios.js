'use strict';

module.exports = {

  async up(queryInterface, Sequelize) {

    await queryInterface.createTable('usuarios', {

      id: {
        type: Sequelize.INTEGER,
        primaryKey: true,
        autoIncrement: true,
        allowNull: false
      },

      nome: {
        type: Sequelize.STRING
      },

      email: {
        type: Sequelize.STRING,
        unique: true,
        allowNull: false
      },

      senha: {
        type: Sequelize.STRING,
        allowNull: false
      },

      tipo: {
        type: Sequelize.STRING,
        defaultValue: 'trainer'
      },

      created_at: {
        type: Sequelize.DATE,
        allowNull: false
      },

      updated_at: {
        type: Sequelize.DATE,
        allowNull: false
      }

    });
  },

  async down(queryInterface) {

    await queryInterface.dropTable('usuarios');
  }
};