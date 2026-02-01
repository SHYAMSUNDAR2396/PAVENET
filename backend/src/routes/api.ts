import { Router, Request, Response } from 'express';
import { AnomalyAnalysisService } from '../services/anomalyAnalysisService';

// In-memory store for demo; replace with DB later
interface StoredEvent {
  id: string;
  latitude: number;
  longitude: number;
  severity: 'low' | 'medium' | 'high' | null;
  confidence: number;
  event_type: 'pothole' | 'speed_breaker' | 'rough_road' | 'normal_road' | 'sensor_noise';
  timestamp: string; // ISO
}

const router = Router();
const analysis = new AnomalyAnalysisService();
const events: StoredEvent[] = [];

// POST /api/detect
router.post('/detect', (req: Request, res: Response) => {
  try {
    const {
      sampling_rate,
      speed,
      orientation_status,
      accelerometer_time_series,
      latitude,
      longitude,
    } = req.body || {};

    if (!Array.isArray(accelerometer_time_series) || typeof latitude !== 'number' || typeof longitude !== 'number') {
      return res.status(400).json({ message: 'Invalid payload' });
    }

    const result = analysis.analyzeAccelerometerData(accelerometer_time_series, Number(speed) || 0);

    // Create an ID and store
    const id = `${Date.now()}-${Math.random().toString(36).slice(2, 8)}`;
    const stored: StoredEvent = {
      id,
      latitude,
      longitude,
      severity: result.severity,
      confidence: result.confidence,
      event_type: result.eventType as StoredEvent['event_type'],
      timestamp: new Date().toISOString(),
    };
    events.push(stored);

    return res.json({
      id,
      analysis: result,
    });
  } catch (e) {
    console.error('detect error', e);
    return res.status(500).json({ message: 'Internal error' });
  }
});

// POST /api/confirm
router.post('/confirm', (req: Request, res: Response) => {
  const { id, confirmed } = req.body || {};
  const idx = events.findIndex(e => e.id === id);
  if (idx === -1) return res.status(404).json({ message: 'Not found' });
  // For demo, no separate field; we could bump confidence slightly on confirmation
  if (confirmed === true) {
    events[idx].confidence = Math.min(0.99, (events[idx].confidence || 0.6) + 0.1);
  }
  return res.json({ message: 'ok' });
});

// GET /api/potholes?lat=&lon=&radius=
router.get('/potholes', (req: Request, res: Response) => {
  // For demo, just return all stored events
  return res.json(events);
});

// health
router.get('/health', (_req, res) => res.json({ status: 'ok' }));

export default router;
