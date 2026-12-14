# DRIVE-SAFE X

**FPGA-based driver monitoring and simulated vehicle safety prototype**

Developed by Hassan — Master Smart Industry.

[Interactive public demo](https://elhassanchiouchiou.github.io/drive-safe-x/) (available after GitHub Pages deployment).

## Overview

A PC webcam and MediaPipe Face Landmarker estimate eye openness using the Eye Aspect Ratio (EAR). Python sends eye states to an Artix-7 FPGA, which implements timing, state transitions, a latched stop and a communication watchdog. The FPGA returns its state to Python, which drives a simulated speed, audible alerts and a local dashboard. MATLAB plots recorded measurements.

```mermaid
flowchart LR
 A[Webcam] --> B[Python / MediaPipe / EAR]
 B -->|UART O C F| C[FPGA / Verilog FSM]
 C -->|UART R W S F| D[Python dashboard]
 C --> E[LEDs and 7-segment display]
 D --> F[Simulated speed and sound]
 B --> G[CSV]
 G --> H[MATLAB]
```

## Hardware and software

Nexys 4 DDR, XC7A100T-CSG324-1, 100 MHz; Vivado 2018.1; Windows 10; Python 3.11; OpenCV, MediaPipe, NumPy, PySerial; MATLAB.

## Operating states

| FPGA state | Condition | Display | Simulated speed target |
|---|---|---|---|
| RUN | Eyes open or brief closure | rUn | 80 km/h |
| WARNING | Continuous closure around 1 s | ALErt | 80 km/h; audible warning |
| STOP | Continuous closure around 3 s | StoP | 0 km/h; progressive deceleration |
| FAULT | Face unavailable or UART watchdog expiry | Err | 0 km/h |

STOP is latched; reset with BTNC and fresh open-eye input. Speed is calculated by Python, not measured or controlled by the FPGA. The original dashboard targets zero on STOP/FAULT, not WARNING.

## Run locally (Windows)

1. Extract or clone the repository. Open Vivado and run `source C:/path/to/drive-safe-x/create_project.tcl` in Tcl Console (adjust path). Generate bitstream and program the board.
2. Run `SETUP_PYTHON.bat` to install dependencies in `.venv`. First camera launch downloads the MediaPipe model.
3. Run `RUN_VISION.bat` to test vision independently, or `RUN_LIVE.bat` to test the FPGA. Close with Q before launching the dashboard.
4. Run `RUN_DASHBOARD.bat` and visit http://127.0.0.1:8000. Default port COM8; adjust with ` .venv\Scripts\python.exe Python\dashboard.py --port COMx ` if needed. Close with Ctrl+C.
5. After recording a session with RUN_LIVE, run `MATLAB/analyse_ear.m` in MATLAB. It reads `Python/measurements.csv`; dashboard recordings are separate.

## Experimental observations

The developer reported successful webcam detection, FPGA communication, display, alarm and simulated stopping. A MATLAB plot showed about 340 seconds of observations, EAR often near 0.25–0.40 during apparent open-eye periods, low values during closures, and simulated speed transitions between 80 and 0 km/h. Some EAR spikes require investigation. Raw measurements and labeled ground truth are not included; accuracy and latency have not been quantified.

## Repository

- `FPGA/`: Verilog and XDC constraints.
- `Python/`: vision, UART, local HTTP dashboard and dependencies.
- `MATLAB/`: offline analysis.
- `Documentation/`: French technical report and test protocol.
- `index.html`: GitHub Pages demo, synthetic data only.

## Limitations and privacy

Educational prototype only, not certified, not for use while driving and not connected to a real vehicle. EAR thresholds are experimental and subject to lighting, pose and tracking quality. Camera frames are served locally on loopback; do not publish personal videos, camera recordings or raw measurements without consent. Public demo uses synthetic telemetry, not the physical board.
