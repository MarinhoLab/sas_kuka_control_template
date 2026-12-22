FROM ghcr.io/marinholab/sas-full:jazzy
LABEL authors="murilomarinho"
SHELL ["/bin/bash", "-c"]
ENV BASH_ENV="/etc/bash_env"

# The relay of robot_and_simulation_v2_example_py_launch.py
RUN apt-get update && apt-get install -y ros-jazzy-topic-tools

RUN mkdir -p ~/sas_tutorial_workspace/src
RUN cd ~/sas_tutorial_workspace/src && git clone https://github.com/MarinhoLab/sas_kuka_control_template.git
RUN cd ~/sas_tutorial_workspace/src/sas_kuka_control_template/docker/scripts && chmod +x setup_environment.sh
RUN cd ~/sas_tutorial_workspace/src/sas_kuka_control_template/docker/scripts && ./setup_environment.sh

