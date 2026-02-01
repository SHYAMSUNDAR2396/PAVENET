"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
const express_1 = require("express");
const eventsController_1 = require("../controllers/eventsController");
const router = (0, express_1.Router)();
// Route to create a new pothole detection event
router.post('/events', eventsController_1.createEvent);
// Route to get all pothole detection events
router.get('/events', eventsController_1.getEvents);
exports.default = router;
