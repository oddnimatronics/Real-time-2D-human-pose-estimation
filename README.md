# Real-Time 2D Human Pose Estimation Analysis

This repository contains the source code, experiments, and reports for our course assignment on Image Processing and Computer Vision course.

## Project Goal

The goal of this project is to develop and analyze a system for real-time 2D human pose estimation. The primary focus is on understanding model architecture and performance trade-offs through experimentation and optimization.

## Models Analyzed

This project includes an in-depth analysis of the following model(s):

### 1. Lightweight OpenPose

The core of this analysis is based on the paper "Real-time 2D Multi-Person Pose Estimation on CPU: Lightweight OpenPose". The original source code is included as a git submodule in the `lightweight_openpose/` directory.

- **Original Paper:** [https://arxiv.org/pdf/1811.12004.pdf](https://arxiv.org/pdf/1811.12004.pdf)
- **Original GitHub Repository:** [https://github.com/Daniil-Osokin/lightweight-human-pose-estimation-pytorch.git](https://github.com/Daniil-Osokin/lightweight-human-pose-estimation-pytorch.git)

#### Prerequisites

1.  [Git](https://git-scm.com/book/en/v2/Getting-Started-Installing-Git)
2.  [Docker Desktop](https://www.docker.com/products/docker-desktop/) or Docker Engine for Linux.

#### 1. Initial Setup

Follow these steps to set up the project on your local machine.

##### 1.1. Clone the Repository

This project uses Git submodules to include the original model source code. Clone the repository using the `--recurse-submodules` flag to download everything at once.

```bash
git clone --recurse-submodules https://github.com/YOUR_USERNAME/pose-estimation-assignment.git
cd pose-estimation-assignment
```

_If you forgot the flag, you can initialize the submodule later by running `git submodule update --init`._

##### 1.2. Build the Docker Image

The project is containerized to ensure a consistent and reproducible environment. Build the Docker image for the Lightweight OpenPose model. This may take 5-15 minutes.

```bash
# Note the path to the Dockerfile
docker build -t lightweight-pose -f docker/lightweight_openpose.Dockerfile .
```

#### 2. Running the Model

##### 2.1. Prepare the Data

The model requires the COCO 2017 dataset and a pre-trained model checkpoint.

1.  Create a data directory on your machine (outside of this project folder), for example: `mkdir ~/pose_data`.
2.  Follow the download instructions from the original repository [here](https://github.com/Daniil-Osokin/lightweight-human-pose-estimation-pytorch#pre-trained-model) to download the COCO dataset and the `checkpoint_iter_370000.pth` file into your `~/pose_data` directory.

##### 2.2. Start the Development Container

To run any scripts (training, validation, demo), start an interactive container session. This command maps your local project folder into `/app` and your data folder into `/data` inside the container.

```bash
# Make sure you are in the root of the 'pose-estimation-assignment' directory
docker run -it --rm \
  -v ~/pose_data:/data \
  -v "$(pwd)":/app \
  lightweight-pose
```

You will now have a command prompt `root@...:/app#`. You are inside the container.

##### 2.3. Example: Run the Validation Script

From inside the container, you can run any of the model's scripts. For example, to run validation:

```bash
# This command is run INSIDE the container
python lightweight_openpose/val.py \
  --labels /data/coco/annotations/person_keypoints_val2017.json \
  --images-folder /data/coco/val2017 \
  --checkpoint-path /data/checkpoint_iter_370000.pth
```
```
