import SwiftUI

struct ContentView: View {

    @StateObject private var viewModel = GoniometerViewModel()

    var body: some View {
        VStack(spacing: 25) {

            Text("Digital Goniometer")
                .font(.largeTitle)
                .bold()
                .foregroundColor(.blue)

            Text("Place your iPhone flat against the centre of your lower back. Stand upright and calibrate before bending forward.")
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)

            Text("LIVE ANGLE")
                .font(.headline)

            Text("\(Int(viewModel.liveAngle.rounded()))°")
                .font(.system(size: 75, weight: .bold))
                .foregroundColor(.blue)

            Text(viewModel.status)
                .font(.headline)

            Button("Calibrate") {
                viewModel.calibrate()
            }
            .buttonStyle(.borderedProminent)
            .disabled(viewModel.isCapturing)

            Button("Start") {
                viewModel.startCapture()
            }
            .buttonStyle(.borderedProminent)
            .tint(.green)
            .disabled(!viewModel.isCalibrated || viewModel.isCapturing)

            Button("Stop") {
                viewModel.stopCapture()
            }
            .buttonStyle(.borderedProminent)
            .tint(.red)
            .disabled(!viewModel.isCapturing)

            if let result = viewModel.result {
                Text("Minimum: \(Int(result.minimumAngle.rounded()))°")
                Text("Maximum: \(Int(result.maximumAngle.rounded()))°")
                Text("Range: \(Int(result.rangeOfMotion.rounded()))°")
            }

            Spacer()
        }
        .padding()
    }
}