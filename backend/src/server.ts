import express from 'express';
import bodyParser from 'body-parser';
import dotenv from 'dotenv';
import cors from 'cors';
import apiRouter from './routes/api';

dotenv.config();

const app = express();
const PORT = process.env.PORT || 3000;

// Middleware
app.use(cors());
app.use(bodyParser.json());
app.use(bodyParser.urlencoded({ extended: true }));

// Routes
app.use('/api', apiRouter);

// Root route for basic info
app.get('/', (_req, res) => {
  res.json({
    name: 'pothole-detection-backend',
    status: 'ok',
    endpoints: ['/api/health', '/api/detect', '/api/confirm', '/api/potholes'],
  });
});

// Start the server
app.listen(PORT, () => {
  console.log(`Server is running on http://localhost:${PORT}`);
});