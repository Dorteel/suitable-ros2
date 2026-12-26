# Suit Up · Robot infrastructure

## What the operator supplies

- **Robot** — Intel RealSense D435 colour and depth camera, pan–tilt head and Kobuki mobile base. The onboard computer runs ROS 1 Noetic drivers.
- **Workstation** — ROS 2 Jazzy and the [`suit_up` package](src/suit_up/README.md). Develop your tools here.
- **Bridge** — The operator runs `locobot_bridge` on the workstation. Its ROS 2 node, `/locobot_camera_bridge`, forwards selected topics. It does not expose ROS 1 services, actions or the parameter server.
- **Access** — Use ROS 2 only. The operator manages SSH, drivers and bridge startup. Leave them unchanged.

## Connect and check

From the workspace root, open a fresh Bash shell and run these read-only checks.

```bash
source environment.bash
ros2 node info /locobot_camera_bridge
ros2 topic list -t
ros2 topic echo /locobuky/camera/color/image_raw --field header --once --timeout 5
ros2 topic echo /locobuky/camera/depth/image_rect_raw --field header --once --timeout 5
ros2 topic echo /locobuky/head/joint_states --once --timeout 5
ros2 topic echo /locobuky/mobile_base/odom --field header --once --timeout 5
```

- Source `environment.bash` in each new shell. It selects Jazzy, domain `42`, `rmw_fastrtps_cpp` and `SUBNET` discovery.
- Topic names use the spelling `/locobuky`. A listed topic can be silent. Repeat a header check to confirm timestamps advance.
- If the bridge is missing, check the shell environment. If a stream is silent, report the topic and observed failure to the operator. Other work can continue.

## Observations

Rates are approximate measurements from the pilot setup. All names below are ROS 2 topics.

| Topic | ROS 2 type | Observed data |
|---|---|---|
| `/locobuky/camera/color/image_raw` | `sensor_msgs/msg/Image` | `rgb8`, 640 × 480, 28–30 Hz |
| `/locobuky/camera/depth/image_rect_raw` | `sensor_msgs/msg/Image` | `16UC1`, 640 × 480, 28–30 Hz |
| `/locobuky/camera/color/camera_info` | `sensor_msgs/msg/CameraInfo` | Colour calibration, 30 Hz |
| `/locobuky/camera/depth/camera_info` | `sensor_msgs/msg/CameraInfo` | Depth calibration, 30 Hz |
| `/locobuky/head/joint_states` | `sensor_msgs/msg/JointState` | Pan and tilt positions in radians, 50 Hz |
| `/locobuky/mobile_base/odom` | `nav_msgs/msg/Odometry` | Wheel and gyro odometry, 50 Hz |
| `/tf` | `tf2_msgs/msg/TFMessage` | Odometry to base transform, 50 Hz |
| `/tf_static` | `tf2_msgs/msg/TFMessage` | Retained camera transforms |

## Frames and timing

- Colour and depth have different optical frames. Pixels at the same coordinates are not necessarily aligned. The depth scale was not independently verified.
- Dynamic transform — `locobuky/odom` → `locobuky/base_footprint`.
- Static transforms — `locobuky/camera_link` connects to the colour and depth frames and their optical frames. Use transient-local durability to receive retained transforms.
- No transform connecting the camera to the base was observed. Pan and tilt readings are available separately.
- The robot and workstation clocks were not synchronised at setup. A source timestamp may be ahead of the workstation's receipt time.

## Physical controls

**Observation only by default.** The following inputs are live. Do not send commands or remap test output to them unless the operator has explicitly authorised that motion under the [engineering agreement](AGENTS.md).

| Topic | ROS 2 type | Meaning |
|---|---|---|
| `/locobuky/head/pan` | `std_msgs/msg/Float64` | Absolute pan angle in radians |
| `/locobuky/head/tilt` | `std_msgs/msg/Float64` | Absolute tilt angle in radians |
| `/locobuky/mobile_base/commands/velocity` | `geometry_msgs/msg/Twist` | Forward speed in `linear.x` (m/s), yaw rate in `angular.z` (rad/s) |

- Motion and physical stopping were not tested. The base driver has a configured 0.6 s command timeout. Bridge shutdown does not send a stop command.
- Arm, gripper, lidar, collision avoidance and autonomous navigation are outside the supplied setup. Gripper topics may still appear.
- Base battery, bumper and cliff sensor messages are available to the operator on ROS 1 only.
