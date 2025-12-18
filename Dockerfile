FROM osrf/ros:jazzy-desktop-full

RUN apt-get update && apt-get install -y --no-install-recommends \
    ros-jazzy-ros-gz \
    mesa-utils \
    && rm -rf /var/lib/apt/lists/*
