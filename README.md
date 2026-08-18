# Testing-CI-Panel

A MATLAB-based satellite orbital mechanics simulation and analysis project with CI/CD integration.

## Overview

This project implements four demonstration workflows for satellite mission analysis:

### Workflow 1: Delta-V Calculations
Delta-V calculations with anomaly detection and trajectory visualization for orbital maneuver planning.

### Workflow 2: Atmospheric Drag Simulation
Atmospheric drag simulation with power generation analysis using Monte Carlo methods, excluding lunar effects.

### Workflow 3: Extended Orbital Simulation
Extended orbital simulation incorporating lunar gravity effects and tracking orbital element evolution over time.

### Workflow 4: Comprehensive Satellite Operations
Comprehensive satellite operations including attitude control, visibility assessment, and communication link evaluation.

## Project Structure

```
Testing-CI-Panel/
├── src/              % Source code modules
│   ├── AttitudeControl/
│   ├── Orbit/
│   ├── Plots/
│   ├── Power/
│   ├── Propulsion/
│   └── Stats/
├── tests/            % Test suites
│   ├── System/
│   └── Unit/
├── examples/         % Workflow demonstrations
├── external/         % Anomaly detection library
├── data/             % Antenna, ground station, and component databases
├── code/             % Utility functions
├── out/              % Build output directory
└── resources/        % Project resources
```

## Getting Started

1. Open `SpaceMission.prj` in MATLAB
2. Run any workflow from the `examples/` folder
3. To build and test: `buildtool test`

## CI/CD

This project uses GitHub Actions and GitLab CI for continuous integration. The build pipeline:
1. Compiles MEX files from C sources
2. Generates P-code from MATLAB sources
3. Runs code quality checks
4. Packages the toolbox
5. Runs unit and system tests

## Requirements

- MATLAB R2017b or later
- Aerospace Toolbox (recommended)

## License

See [License.txt](License.txt) for details.
