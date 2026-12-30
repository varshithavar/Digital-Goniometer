
import Foundation

struct CaptureSession {

    let readings: [AngleReading]

    var minimumAngle: Double {
        readings.map { $0.angle }.min() ?? 0
    }

    var maximumAngle: Double {
        readings.map { $0.angle }.max() ?? 0
    }

    var rangeOfMotion: Double {
        maximumAngle - minimumAngle
    }
}
