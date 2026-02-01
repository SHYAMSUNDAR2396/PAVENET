"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
const express_1 = require("express");
const anomalyAnalysisService_1 = require("../services/anomalyAnalysisService");
const router = (0, express_1.Router)();
const analysis = new anomalyAnalysisService_1.AnomalyAnalysisService();
const events = [];
// POST /api/detect
router.post('/detect', (req, res) => {
    try {
        const { sampling_rate, speed, orientation_status, accelerometer_time_series, latitude, longitude, } = req.body || {};
        if (!Array.isArray(accelerometer_time_series) || typeof latitude !== 'number' || typeof longitude !== 'number') {
            return res.status(400).json({ message: 'Invalid payload' });
        }
        const result = analysis.analyzeAccelerometerData(accelerometer_time_series, Number(speed) || 0);
        // Create an ID and store
        const id = `${Date.now()}-${Math.random().toString(36).slice(2, 8)}`;
        const stored = {
            id,
            latitude,
            longitude,
            severity: result.severity,
            confidence: result.confidence,
            event_type: result.eventType,
            timestamp: new Date().toISOString(),
        };
        events.push(stored);
        return res.json({
            id,
            analysis: result,
        });
    }
    catch (e) {
        console.error('detect error', e);
        return res.status(500).json({ message: 'Internal error' });
    }
});
// POST /api/confirm
router.post('/confirm', (req, res) => {
    const { id, confirmed } = req.body || {};
    const idx = events.findIndex(e => e.id === id);
    if (idx === -1)
        return res.status(404).json({ message: 'Not found' });
    // For demo, no separate field; we could bump confidence slightly on confirmation
    if (confirmed === true) {
        events[idx].confidence = Math.min(0.99, (events[idx].confidence || 0.6) + 0.1);
    }
    return res.json({ message: 'ok' });
});
// GET /api/potholes?lat=&lon=&radius=
router.get('/potholes', (req, res) => {
    // For demo, just return all stored events
    return res.json(events);
});
// health
router.get('/health', (_req, res) => res.json({ status: 'ok' }));
exports.default = router;
