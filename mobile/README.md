# Pothole Detection Mobile Application

This Flutter mobile application is designed to detect road anomalies, specifically potholes, using smartphone accelerometer data and GPS. The app provides real-time monitoring of road conditions while driving and alerts users when potential potholes are detected.

## Features

- **Drive Mode**: Start and stop data collection while driving. Live indicators for speed and sensor status are displayed.
- **Detection Alerts**: Alerts users when a potential pothole is detected, providing details about severity and confidence.
- **Drive Summary**: Displays a summary of the drive, including distance traveled, number of potholes detected, and average road quality score.
- **Dashboard**: Presents key metrics such as total potholes detected, high-risk zones, and average repair priority score.
- **Pothole List View**: Lists detected potholes with details like location, severity, confidence, and status.
- **Map Heatmap**: Visualizes road damage density using a heatmap, highlighting areas that require urgent repair.

## Setup Instructions

1. **Clone the Repository**:
   ```bash
   git clone <repository-url>
   cd pothole-detection-app/mobile
   ```

2. **Install Dependencies**:
   Ensure you have Flutter installed. Run the following command to install the necessary packages:
   ```bash
   flutter pub get
   ```

3. **Run the Application**:
   Use the following command to run the app on an emulator or connected device:
   ```bash
   flutter run
   ```

## Usage Guidelines

- **Drive Mode**: Tap the "Start Drive" button to begin collecting data. The app will monitor road conditions in real time.
- **Alerts**: If a potential pothole is detected, an alert will slide up from the bottom of the screen. Users can confirm or dismiss the alert.
- **Summary**: After stopping the drive, a summary screen will display the distance traveled and the number of potholes detected.

## Dependencies

- `sensors_plus`: For accessing accelerometer data.
- `geolocator`: For GPS location services.
- `google_maps_flutter`: For visualizing pothole locations on a map.
- `dio`: For making API calls to the backend.

## Contributing

Contributions are welcome! Please submit a pull request or open an issue for any enhancements or bug fixes.

## License

This project is licensed under the MIT License. See the LICENSE file for details.