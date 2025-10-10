# Start from an official Python 3.6 image, which is based on Debian 9 ("Stretch")
FROM python:3.6-slim-stretch

# --- FIX for End-of-Life Repositories ---
# Debian "Stretch" is no longer in the main repos. We need to point apt to the archive.
RUN sed -i 's/deb.debian.org/archive.debian.org/g' /etc/apt/sources.list && \
    sed -i 's/security.debian.org/archive.debian.org/g' /etc/apt/sources.list && \
    sed -i 's/stretch-updates/stretch/g' /etc/apt/sources.list

# Set the working directory inside the container
WORKDIR /app

# Install necessary system dependencies for building and running
# - build-essential: provides C/C++ compilers (like gcc)
# - libgl1-mesa-glx: needed for OpenCV's GUI functions
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    libgl1-mesa-glx \
    && apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Upgrade pip to the latest version within the Python 3.6 environment
RUN pip install --upgrade pip

# --- FIX for PyTorch 0.4.1 Installation ---
RUN pip install https://download.pytorch.org/whl/cpu/torch-0.4.1-cp36-cp36m-linux_x86_64.whl
RUN pip install torchvision==0.2.1

# --- FIX for Build-Time Dependencies ---
# Pre-install dependencies needed to compile other packages from source.
RUN pip install cython numpy

# --- FIX for OpenCV Installation ---
# Install a specific version of opencv-python that has a pre-compiled wheel for Python 3.6
# This avoids compiling from source, which takes over an hour.
RUN pip install opencv-python==4.1.2.30

# Copy the requirements file
COPY docker/lightweight_openpose_requirements.txt ./requirements.txt

# Install the rest of the Python dependencies (now without opencv)
RUN pip install -r requirements.txt

# Copy the rest of the project source code into the container
COPY . .

# Set the default command to run when the container starts.
CMD ["/bin/bash"]
