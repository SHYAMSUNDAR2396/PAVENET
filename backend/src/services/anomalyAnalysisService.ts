export type EventType = 'pothole' | 'speed_breaker' | 'rough_road' | 'normal_road' | 'sensor_noise';
export type Severity = 'low' | 'medium' | 'high' | null;

export interface AnomalyAnalysisResult {
    eventDetected: boolean;
    eventType: EventType;
    severity: Severity;
    confidence: number;
    keyObservations: string[];
    reasoningSummary: string;
    recommendedAction: 'ignore' | 'log' | 'request_user_confirmation';
}

export class AnomalyAnalysisService {
    analyzeAccelerometerData(
        data: Array<{ timestamp_ms: number; ax: number; ay: number; az: number }>,
        speed: number
    ): AnomalyAnalysisResult {
        if (!data || data.length === 0) {
            return {
                eventDetected: false,
                eventType: 'sensor_noise',
                severity: null,
                confidence: 0.0,
                keyObservations: ['No accelerometer samples provided'],
                reasoningSummary: 'Empty window',
                recommendedAction: 'ignore',
            };
        }

        // Compute magnitude per sample
        const mags = data.map(({ ax, ay, az }) => Math.sqrt(ax * ax + ay * ay + az * az));
        const mean = mags.reduce((s, v) => s + v, 0) / mags.length;
        const variance = mags.reduce((s, v) => s + Math.pow(v - mean, 2), 0) / mags.length;
        const std = Math.sqrt(variance) || 1;

        const spikeThreshold = mean + 2.5 * std;
        let peak = 0;
        let peakIdx = -1;
        mags.forEach((m, i) => {
            if (m > spikeThreshold && m > peak) {
                peak = m;
                peakIdx = i;
            }
        });

        if (peakIdx === -1) {
            return {
                eventDetected: false,
                eventType: 'normal_road',
                severity: null,
                confidence: 0.35,
                keyObservations: ['No significant spikes detected'],
                reasoningSummary: 'Signal within nominal band',
                recommendedAction: 'log',
            };
        }

        const winStart = Math.max(0, peakIdx - 3);
        const winEnd = Math.min(data.length, peakIdx + 4);
        const window = data.slice(winStart, winEnd);
        const spikeDurationMs = window.length > 1 ? window[window.length - 1].timestamp_ms - window[0].timestamp_ms : 0;
        const recovery = data.slice(peakIdx + 1, peakIdx + 6);
        const recMean = recovery.length
            ? recovery
                    .map(({ ax, ay, az }) => Math.sqrt(ax * ax + ay * ay + az * az))
                    .reduce((s, v) => s + v, 0) / recovery.length
            : mean;
        const recoveryFast = Math.abs(recMean - mean) < std * 0.8;

        const severity: Severity = peak > mean + 4 * std ? 'high' : peak > mean + 3 * std ? 'medium' : 'low';
        const confidenceBase = Math.min(0.9, (peak - spikeThreshold) / spikeThreshold + 0.5);
        const speedFactor = speed > 40 ? 0.1 : -0.05;
        const confidence = Math.max(0.3, Math.min(0.95, confidenceBase + speedFactor));

        const eventType: EventType = spikeDurationMs < 250 && recoveryFast ? 'pothole' : 'rough_road';

        return {
            eventDetected: true,
            eventType,
            severity,
            confidence,
            keyObservations: [
                `Peak ${peak.toFixed(2)} vs mean ${mean.toFixed(2)} (std ${std.toFixed(2)})`,
                `Spike duration ~${spikeDurationMs} ms`,
                recoveryFast ? 'Rapid post-spike recovery' : 'Slow settling after spike',
                `Speed ${speed} km/h`,
            ],
            reasoningSummary: `Detected ${eventType} with ${peak.toFixed(2)} m/s² impulse and ${spikeDurationMs} ms width`,
            recommendedAction: eventType === 'pothole' ? 'request_user_confirmation' : 'log',
        };
    }
}