# SAS KUKA Control Template

> [!TIP]
> Repository for this template: https://github.com/MarinhoLab/sas_kuka_control_template \
> More information about SmartArmStack is available in https://smartarmstack.github.io/.

This is a control template for [KUKA](https://www.kuka.com/en-gb/products/robotics-systems) robotic manipulators. It
relies on [`sas_robot_driver_kuka`](https://github.com/MarinhoLab/sas_robot_driver_kuka) to communicate with the robot via
[Sunrise.FRI](https://my.kuka.com/s/category/software/system-software-extension/kuka-sunrise-extensions/kuka-sunrisefri/0ZG1i000000XapDGAS?language=en_US).

| Demo | What it does |
|---|---|
| [Gazebo](#gazebo) | Moves the joints of a simulated LBR iiwa 14 R820 |
| [CoppeliaSim](#coppeliasim) | Moves the joints of a simulated LBR iiwa 14 R820 |
| [Real robot](#real-robot) | **Moves the joints of your robot** |
| [Real robot and simulation](#real-robot-and-simulation) | **Moves the joints of your robot**, and the robot in CoppeliaSim follows it |

All demos run in Docker. To make your own controller, clone this repository and change the sample code in `scripts`. See
[Example program](#example-program).

## Simulation

The simulators open a window, so run these demos on a Linux computer with a screen.

### Gazebo

![The simulated KUKA robot moves all its joints in Gazebo](media/gazebo_simulation.gif)

Run

```commandline
git clone https://github.com/MarinhoLab/sas_kuka_control_template.git
cd sas_kuka_control_template

xhost +local:root
docker compose -f docker/gazebo/compose.yml up
```

When the robot is visible, move its joints from another terminal:

```commandline
docker exec -it sas_kuka_control_template_gazebo bash -c "ros2 run sas_robot_driver_gazebo joint_interface_example.py --ros-args -p robot_topic_name:=kuka_sim_1"
```

On a computer without a screen or GPU, use `docker/gazebo/compose-headless.yml` instead, without the `xhost` line.

### CoppeliaSim

https://github.com/user-attachments/assets/d0c00b59-8b45-4c11-9c85-6ec9807eda97

The robot and the frames `x` and `xd` in the scene `scenes/KUKAR820_4100rev0_sas.ttt` have the
[scripts of `sas_robot_driver_coppeliasim`](https://github.com/MarinhoLab/sas_robot_driver_coppeliasim#adding-capabilities-to-your-own-scenes),
which connect them with ROS 2.

Run

```commandline
mkdir -p ~/sas_tutorial_workspace/docker/sas_kuka_control_template/simulation_demo_v2
cd ~/sas_tutorial_workspace/docker/sas_kuka_control_template/simulation_demo_v2
curl -OL https://raw.githubusercontent.com/MarinhoLab/sas_kuka_control_template/refs/heads/main/docker/coppeliasim/simulation_demo_v2/compose.yml

xhost +local:root
docker compose up
```

## Real robot

> [!CAUTION]
> For using the real robot, you **must** have the risk assessments in place.
> This guide is meant to be helpful but holds absolutely no liability whatsoever. More details are available in the software license.

> [!WARNING]
> This code will move the robot. Be sure that the workspace is free and safe for operation.
> Be sure that the robot is in a joint configuration in which it will not hit itself or anything around it.

https://github.com/user-attachments/assets/8340a929-487e-4ed7-b256-809f769bc446

### Before you start

1. Prepare the Sunrise Cabinet for the automatic mode. This takes a number of steps. Refer to the vendor for complete
   instructions.
2. Install [this app](https://github.com/MarinhoLab/sas_robot_driver_kuka/blob/jazzy/teaching_pendant_app/MM_FRI_RobotApp.java)
   in the Sunrise Cabinet. Do not start it yet.
3. Set the IP address of this computer, on the interface that is connected to the robot, to `192.170.10.12`. The app
   expects it, and you can change it there. The IP address of the KUKA interface is usually `192.170.10.2`.

> [!IMPORTANT]
> Start the app **during the countdown** of the demo, when about 5 seconds are left. The app waits 10 seconds for this
> computer, and this computer waits only 1 second for the app. If one of them was too late, stop both and try again.

### Robot demo

After a countdown of 10 seconds, every joint moves by up to 10 degrees to both sides of where it is, for about 50 seconds.
Be sure that no joint is within 10 degrees of its limit.

Run

```commandline
mkdir -p ~/sas_tutorial_workspace/docker/sas_kuka_control_template/robot_demo
cd ~/sas_tutorial_workspace/docker/sas_kuka_control_template/robot_demo
curl -OL https://raw.githubusercontent.com/MarinhoLab/sas_kuka_control_template/refs/heads/main/docker/robot_demo/compose.yml

docker compose up --build
```

Press `CTRL+C` to stop. During the countdown, this ends the demo before the robot moves. It does not replace the
emergency stop.

`--build` gets the latest version of the demo from GitHub. Without an internet connection, leave it out after the
first time.

### Real robot and simulation

This is the same movement of the real robot, and the robot in CoppeliaSim gets the same joint targets.

Run

```commandline
mkdir -p ~/sas_tutorial_workspace/docker/sas_kuka_control_template/robot_and_simulation_v2_demo
cd ~/sas_tutorial_workspace/docker/sas_kuka_control_template/robot_and_simulation_v2_demo
curl -OL https://raw.githubusercontent.com/MarinhoLab/sas_kuka_control_template/refs/heads/main/docker/coppeliasim/robot_and_simulation_v2_demo/compose.yml

xhost +local:root
docker compose up
```

## Example program

> [!WARNING]
> This program moves the robot whose name is in `robot_topic_name`, also if it is the real one.

| Program | Parameter | Default | Purpose |
|---|---|---|---|
| `joint_interface_example.py` | `robot_topic_name` | `kuka_sim_1` | Moves the joints |

The robots have these names:

| Name | Robot |
|---|---|
| `kuka_1` | The real robot |
| `kuka_sim_1` | The robot in Gazebo |
| `sas_robot_driver_coppeliasim/LBR_iiwa_14_R820` | The robot in CoppeliaSim |

The launch files take all parameters from `config/config.yaml`, which has a block for each node. To use another file, add
`config_file:=<path>`. After a change in this repository, build the package again.
