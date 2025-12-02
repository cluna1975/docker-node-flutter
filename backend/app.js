const express = require('express');
const apiRouter = require('./routes');
const setupSwagger = require('./config/swagger.js');

const app = express();

app.use(express.json());

// Swagger UI
setupSwagger(app);

// API routes
app.use('/api', apiRouter);

// 404 Handler
app.use((req, res, next) => {
    res.status(404).json({ message: 'Not Found' });
});

// Error handling middleware
app.use((err, req, res, next) => {
    console.error(err.stack);
    res.status(500).json({ message: 'Something went wrong!' });
});

module.exports = app;
