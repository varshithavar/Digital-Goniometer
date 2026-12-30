
import Foundation
import CoreMotion
import Combine

final class MotionSensorManager: ObservableObject {

    private let motionManager = CMMotionManager()

    @Published var currentAngle: Double = 0
    @Published var isDeviceStable: Bool = false

    private var referenceAngle: Double = 0
    private var isCalibrated: Bool = false

    private var filteredAngle: Double = 0
    private let smoothingFactor = 0.15

    private let updateInterval = 1.0 / 50.0

    func startMonitoring() {

        guard motionManager.isDeviceMotionAvailable else {
            print("Device motion is unavailable")
            return
        }

        motionManager.deviceMotionUpdateInterval = updateInterval

        motionManager.startDeviceMotionUpdates(
            to: OperationQueue.main
        ) { [weak self] motion, error in

            guard let self = self,
                  let motion = motion,
                  error == nil else {
                return
            }

            let gravity = motion.gravity

            // Estimate tilt using the selected gravity axes.
            let rawAngle = atan2(
                gravity.x,
                gravity.z
            ) * 180.0 / .pi

            // Apply low-pass smoothing.
            self.filteredAngle += self.smoothingFactor *
                (rawAngle - self.filteredAngle)

            // Calculate angle relative to calibration.
            self.currentAngle = self.isCalibrated
                ? self.filteredAngle - self.referenceAngle
                : self.filteredAngle

            // Calculate movement and rotation.
            let rotation = motion.rotationRate

            let accelerationChange = sqrt(
                pow(motion.userAcceleration.x, 2) +
                pow(motion.userAcceleration.y, 2) +
                pow(motion.userAcceleration.z, 2)
            )

            let rotationMagnitude = sqrt(
                pow(rotation.x, 2) +
                pow(rotation.y, 2) +
                pow(rotation.z, 2)
            )

            // Check whether the device is stable.
            self.isDeviceStable =
                rotationMagnitude < 0.08 &&
                accelerationChange < 0.08
        }
    }

    func calibrate() -> Bool {

        guard isDeviceStable else {
            return false
        }

        referenceAngle = filteredAngle
        isCalibrated = true
        currentAngle = 0

        return true
    }

    func stopMonitoring() {
        motionManager.stopDeviceMotionUpdates()
    }

    deinit {
        motionManager.stopDeviceMotionUpdates()
    }
}
