#!/bin/bash
# Source this script, so that CTRL+C during the countdown ends the container.
set -e

# Update repository and set FASTRTPS profile to run over UDP when net=host.
cd /root/sas_tutorial_workspace/src/sas_kuka_control_template
git pull || echo "No connection with GitHub. This uses the version that was downloaded before."
export FASTRTPS_DEFAULT_PROFILES_FILE=/root/sas_tutorial_workspace/src/sas_kuka_control_template/docker/scripts/fastrtps_profile.xml

# Build workspace
colcon build
source install/setup.bash

# Show countdown
. /root/sas_tutorial_workspace/src/sas_kuka_control_template/docker/scripts/countdown.sh 10
