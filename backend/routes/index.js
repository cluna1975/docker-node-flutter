const express = require('express');
const healthRouter = require('./health.router');

const router = express.Router();

router.use(healthRouter);
// Agrega aquí otros enrutadores para diferentes recursos
// router.use('/users', require('./users.router'));

module.exports = router;
