# Pothole Detection Backend

This backend application is designed to support the Pothole Detection mobile application by processing accelerometer data collected from vehicles and detecting road anomalies such as potholes. The backend is built using Node.js and Express, and it communicates with a PostgreSQL database to store event data.

## Features

- **Event Processing**: Analyzes accelerometer data to detect anomalies in real-time.
- **API Endpoints**: Provides RESTful API endpoints for the mobile application to submit and retrieve pothole detection events.
- **Data Storage**: Stores event data in a PostgreSQL database for historical analysis and reporting.

## Installation

1. Clone the repository:
   ```
   git clone <repository-url>
   cd pothole-detection-app/backend
   ```

2. Install dependencies:
   ```
   npm install
   ```

3. Set up environment variables:
   Create a `.env` file in the root of the backend directory and add the following variables:
   ```
   DATABASE_URL=<your_database_url>
   PORT=3000
   ```

4. Run the server:
   ```
   npm start
   ```

## API Endpoints

### POST /events

- **Description**: Submit a new pothole detection event.
- **Request Body**:
  ```json
  {
    "latitude": <float>,
    "longitude": <float>,
    "severity": "low | medium | high",
    "confidence": <float>,
    "timestamp": <string>
  }
  ```

### GET /events

- **Description**: Retrieve all pothole detection events.
- **Response**:
  ```json
  [
    {
      "id": <int>,
      "latitude": <float>,
      "longitude": <float>,
      "severity": "low | medium | high",
      "confidence": <float>,
      "timestamp": <string>
    }
  ]
  ```

## Development

- Ensure you have Node.js and npm installed.
- Use TypeScript for type safety and better development experience.
- Follow best practices for API development and data validation.

## License

This project is licensed under the MIT License. See the LICENSE file for more details.