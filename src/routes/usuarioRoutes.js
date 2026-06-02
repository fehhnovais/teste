const Router = require('express').Router();

const UsuarioController =
require('../controllers/UsuarioController');

Router.post(
  '/',
  UsuarioController.store
);

Router.post(
  '/login',
  UsuarioController.login
);

module.exports = Router;