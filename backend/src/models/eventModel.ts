export interface Event {
  id: string;
  latitude: number;
  longitude: number;
  severity: 'low' | 'medium' | 'high';
  confidence: number;
  eventType: 'pothole' | 'speed_breaker' | 'rough_road' | 'normal_road' | 'sensor_noise';
  timestamp: Date;
}