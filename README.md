\# Digital Goniometer



\## Overview

Digital Goniometer is an iOS prototype that measures phone tilt during forward bending. It uses CoreMotion sensor data and does not use a camera.



\## Technologies

\- Swift

\- SwiftUI

\- CoreMotion

\- Combine

\- MVVM Architecture



\## Features

\- Live angle display

\- Upright reference calibration

\- Start and stop measurement

\- Minimum angle calculation

\- Maximum angle calculation

\- Range of motion calculation

\- Smoothed sensor readings

\- Device stability check before calibration



\## Measurement Procedure

1\. Place the iPhone flat against the centre of the lower back.

2\. Stand upright and hold still.

3\. Press Calibrate.

4\. Press Start.

5\. Bend forward as far as comfortable.

6\. Return to the upright position.

7\. Press Stop.

8\. View the measurement results.



\## Architecture

\- Models: Stores sensor readings and measurement sessions.

\- ViewModels: Handles calibration and measurement logic.

\- Views: Displays the SwiftUI interface.



\## Build and Run

This project requires macOS and Xcode to build and run as an iOS application. A physical iPhone is required to test CoreMotion sensor measurements.



\## Limitations

This is an internship prototype, not a clinically validated medical device. Sensor orientation, phone placement, and body movement can affect the results. Physical-device testing is required to validate the angle calculation.

