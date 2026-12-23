#!/bin/bash
# Source this script, so that CTRL+C during the countdown ends the container.
# `|| exit 1`, because bash ignores `set -e` in a script that is sourced in front of `&&`. Without it, the robot would
# move with the previous build when the build fails.

# Update repository and set FASTRTPS profile to run over UDP when net=host.
cd /root/sas_tutorial_workspace/src/sas_kuka_control_template || exit 1
git pull || echo "No connection with GitHub. This uses the version that was downloaded before."
export FASTRTPS_DEFAULT_PROFILES_FILE=/root/sas_tutorial_workspace/src/sas_kuka_control_template/docker/scripts/fastrtps_profile.xml

# Build workspace
colcon build || exit 1
source install/setup.bash || exit 1

# Show countdown
. /root/sas_tutorial_workspace/src/sas_kuka_control_template/docker/scripts/countdown.sh 10 || exit 1
