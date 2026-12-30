
import Foundation
import Combine

final class GoniometerViewModel: ObservableObject {

    @Published var liveAngle: Double = 0
    @Published var status: String = "Not calibrated"
    @Published var isCalibrated: Bool = false
    @Published var isCapturing: Bool = false
    @Published var result: CaptureSession?

    private let sensorManager = MotionSensorManager()
    private var readings: [AngleReading] = []
    private var cancellables = Set<AnyCancellable>()

    init() {
        sensorManager.startMonitoring()

        sensorManager.$currentAngle
            .receive(on: RunLoop.main)
            .sink { [weak self] angle in
                guard let self = self else { return }

                self.liveAngle = angle

                if self.isCapturing {
                    self.readings.append(
                        AngleReading(
                            angle: angle,
                            timestamp: Date()
                        )
                    )
                }
            }
            .store(in: &cancellables)
    }

    func calibrate() {
        guard !isCapturing else { return }

        if sensorManager.calibrate() {
            isCalibrated = true
            liveAngle = 0
            result = nil
            status = "Calibrated"
        } else {
            status = "Hold steady..."
        }
    }

    func startCapture() {
        guard isCalibrated && !isCapturing else {
            return
        }

        readings.removeAll()
        result = nil
        isCapturing = true
        status = "Capturing..."
    }

    func stopCapture() {
        guard isCapturing else { return }

        isCapturing = false

        guard !readings.isEmpty else {
            status = "No readings captured"
            return
        }

        result = CaptureSession(readings: readings)
        status = "Measurement completed"
    }

    deinit {
        sensorManager.stopMonitoring()
    }
}
