"use strict";
var __awaiter = (this && this.__awaiter) || function (thisArg, _arguments, P, generator) {
    function adopt(value) { return value instanceof P ? value : new P(function (resolve) { resolve(value); }); }
    return new (P || (P = Promise))(function (resolve, reject) {
        function fulfilled(value) { try { step(generator.next(value)); } catch (e) { reject(e); } }
        function rejected(value) { try { step(generator["throw"](value)); } catch (e) { reject(e); } }
        function step(result) { result.done ? resolve(result.value) : adopt(result.value).then(fulfilled, rejected); }
        step((generator = generator.apply(thisArg, _arguments || [])).next());
    });
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.confirmEvent = exports.handleEventDetection = void 0;
const anomalyAnalysisService_1 = require("../services/anomalyAnalysisService");
const eventModel_1 = require("../models/eventModel");
const anomalyService = new anomalyAnalysisService_1.AnomalyAnalysisService();
const handleEventDetection = (req, res) => __awaiter(void 0, void 0, void 0, function* () {
    try {
        const eventData = req.body;
        // Validate incoming data
        if (!eventData || !eventData.accelerometerData || !eventData.gpsData) {
            return res.status(400).json({ message: 'Invalid event data' });
        }
        // Analyze the accelerometer data
        const analysisResult = yield anomalyService.analyzeData(eventData.accelerometerData, eventData.gpsData);
        // Save the event to the database
        const newEvent = new eventModel_1.EventModel({
            latitude: eventData.gpsData.latitude,
            longitude: eventData.gpsData.longitude,
            severity: analysisResult.severity,
            confidence: analysisResult.confidence,
            eventType: analysisResult.eventType,
            timestamp: new Date(),
        });
        yield newEvent.save();
        return res.status(200).json({
            message: 'Event processed successfully',
            analysisResult,
        });
    }
    catch (error) {
        console.error('Error processing event:', error);
        return res.status(500).json({ message: 'Internal server error' });
    }
});
exports.handleEventDetection = handleEventDetection;
const confirmEvent = (req, res) => __awaiter(void 0, void 0, void 0, function* () {
    try {
        const { eventId, confirmed } = req.body;
        // Update the event confirmation status
        const event = yield eventModel_1.EventModel.findById(eventId);
        if (!event) {
            return res.status(404).json({ message: 'Event not found' });
        }
        event.confirmed = confirmed;
        yield event.save();
        return res.status(200).json({ message: 'Event confirmation updated' });
    }
    catch (error) {
        console.error('Error confirming event:', error);
        return res.status(500).json({ message: 'Internal server error' });
    }
});
exports.confirmEvent = confirmEvent;
