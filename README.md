# Real-Time 2D Human Pose Estimation Analysis

This repository contains the source code, experiments, and reports for course assignment on Image Processing and Computer Vision.

## Project Goal

The goal of this project is to develop and analyze a system for real-time 2D human pose estimation. The primary focus is on understanding model architecture and performance trade-offs through experimentation and optimization.

## Models Analyzed

This project includes an in-depth analysis of the following model(s):

### 1. Lightweight OpenPose

The core of this analysis is based on the paper "Real-time 2D Multi-Person Pose Estimation on CPU: Lightweight OpenPose". The original source code is included as a git submodule in the `lightweight_openpose/` directory.

- **Original Paper:** [https://arxiv.org/pdf/1811.12004.pdf](https://arxiv.org/pdf/1811.12004.pdf)
- **Original GitHub Repository:** [https://github.com/Daniil-Osokin/lightweight-human-pose-estimation-pytorch.git](https://github.com/Daniil-Osokin/lightweight-human-pose-estimation-pytorch.git)

To run this model, please see the Docker instructions below.

## How to Run (Docker)

This project uses Docker to create a reproducible environment that matches the original model's requirements.

1.  **Build the Docker Image:**
    ```bash
    docker build -t pose-analysis -f docker/lightweight_openpose.Dockerfile .
    ```
2.  **Run the Container:**
    ```bash
    # (Instructions for running your demo/validation will go here)
    ```
