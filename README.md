# Gazebo Experiment

Running Gazebo in a Docker container.

![Screenshot](./gazebo-experiment.png)


### Running locally

To run from a Debian host:

```sh
docker build jazzy-gz:latest .
sudo docker run -it --rm \
  --net=host \
  --shm-size=2g \
  --ipc=host \
  --device=/dev/dri \
  -e DISPLAY=$DISPLAY \
  -e QT_X11_NO_MITSHM=1 \
  -v /tmp/.X11-unix:/tmp/.X11-unix:rw \
  -v $HOME/.Xauthority:/root/.Xauthority:ro \
  -v "$PWD:/ws" -w /ws \
  -e GZ_SIM_RESOURCE_PATH="/ws:${GZ_SIM_RESOURCE_PATH}" \
  -e XAUTHORITY=/root/.Xauthority \
  jazzy-gz:latest bash
```

In container:

```sh
export GZ_IP=127.0.0.1
gz sim -v 4 --render-engine ogre ./worlds/spaceship_world.sdf
```