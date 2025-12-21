FROM osrf/ros:jazzy-desktop-full

RUN apt-get update && apt-get install -y --no-install-recommends \
    ros-jazzy-ros-gz \
    mesa-utils \
    vim \
    && rm -rf /var/lib/apt/lists/*
