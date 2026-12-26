# LoCoBuky topic inventory

A six-second sample before the experiment. Counts refer to received messages. Command routes were inspected without moving the robot.

## ROS 2 workstation

17 topics on domain 42.

| Topic | Type | Observation |
|---|---|---|
| `/locobuky/camera/color/camera_info` | `sensor_msgs/msg/CameraInfo` | 182 received |
| `/locobuky/camera/color/image_raw` | `sensor_msgs/msg/Image` | 172 received |
| `/locobuky/camera/depth/camera_info` | `sensor_msgs/msg/CameraInfo` | 182 received |
| `/locobuky/camera/depth/image_rect_raw` | `sensor_msgs/msg/Image` | 172 received |
| `/locobuky/dynamixel/joint_states` | `sensor_msgs/msg/JointState` | No data |
| `/locobuky/gripper/close` | `std_msgs/msg/Empty` | Gripper driver offline |
| `/locobuky/gripper/joint_states` | `sensor_msgs/msg/JointState` | No data |
| `/locobuky/gripper/open` | `std_msgs/msg/Empty` | Gripper driver offline |
| `/locobuky/head/joint_states` | `sensor_msgs/msg/JointState` | 297 received |
| `/locobuky/head/pan` | `std_msgs/msg/Float64` | Command route present |
| `/locobuky/head/tilt` | `std_msgs/msg/Float64` | Command route present |
| `/locobuky/mobile_base/commands/velocity` | `geometry_msgs/msg/Twist` | Command route present |
| `/locobuky/mobile_base/odom` | `nav_msgs/msg/Odometry` | 301 received |
| `/parameter_events` | `rcl_interfaces/msg/ParameterEvent` | Middleware |
| `/rosout` | `rcl_interfaces/msg/Log` | Middleware |
| `/tf` | `tf2_msgs/msg/TFMessage` | 293 received |
| `/tf_static` | `tf2_msgs/msg/TFMessage` | 4 received |

### Observed transforms

- `locobuky/camera_color_frame` → `locobuky/camera_color_optical_frame`
- `locobuky/camera_depth_frame` → `locobuky/camera_depth_optical_frame`
- `locobuky/camera_link` → `locobuky/camera_color_frame`
- `locobuky/camera_link` → `locobuky/camera_depth_frame`
- `locobuky/odom` → `locobuky/base_footprint`

## ROS 1 robot

77 topics including subscriber-only endpoints. Counts include bridge registrations.

| Topic | Type | Publishers | Subscribers |
|---|---|---:|---:|
| `/diagnostics` | `diagnostic_msgs/DiagnosticArray` | 2 | 0 |
| `/locobuky/camera/color/camera_info` | `sensor_msgs/CameraInfo` | 1 | 1 |
| `/locobuky/camera/color/image_raw` | `sensor_msgs/Image` | 1 | 0 |
| `/locobuky/camera/color/image_raw/compressed` | `sensor_msgs/CompressedImage` | 1 | 1 |
| `/locobuky/camera/color/image_raw/compressed/parameter_descriptions` | `dynamic_reconfigure/ConfigDescription` | 1 | 0 |
| `/locobuky/camera/color/image_raw/compressed/parameter_updates` | `dynamic_reconfigure/Config` | 1 | 0 |
| `/locobuky/camera/color/image_raw/compressedDepth` | `sensor_msgs/CompressedImage` | 1 | 0 |
| `/locobuky/camera/color/image_raw/compressedDepth/parameter_descriptions` | `dynamic_reconfigure/ConfigDescription` | 1 | 0 |
| `/locobuky/camera/color/image_raw/compressedDepth/parameter_updates` | `dynamic_reconfigure/Config` | 1 | 0 |
| `/locobuky/camera/color/image_raw/theora` | `theora_image_transport/Packet` | 1 | 0 |
| `/locobuky/camera/color/image_raw/theora/parameter_descriptions` | `dynamic_reconfigure/ConfigDescription` | 1 | 0 |
| `/locobuky/camera/color/image_raw/theora/parameter_updates` | `dynamic_reconfigure/Config` | 1 | 0 |
| `/locobuky/camera/color/metadata` | `realsense2_camera/Metadata` | 1 | 0 |
| `/locobuky/camera/depth/camera_info` | `sensor_msgs/CameraInfo` | 1 | 1 |
| `/locobuky/camera/depth/image_rect_raw` | `sensor_msgs/Image` | 1 | 0 |
| `/locobuky/camera/depth/image_rect_raw/compressed` | `sensor_msgs/CompressedImage` | 1 | 0 |
| `/locobuky/camera/depth/image_rect_raw/compressed/parameter_descriptions` | `dynamic_reconfigure/ConfigDescription` | 1 | 0 |
| `/locobuky/camera/depth/image_rect_raw/compressed/parameter_updates` | `dynamic_reconfigure/Config` | 1 | 0 |
| `/locobuky/camera/depth/image_rect_raw/compressedDepth` | `sensor_msgs/CompressedImage` | 1 | 1 |
| `/locobuky/camera/depth/image_rect_raw/compressedDepth/parameter_descriptions` | `dynamic_reconfigure/ConfigDescription` | 1 | 0 |
| `/locobuky/camera/depth/image_rect_raw/compressedDepth/parameter_updates` | `dynamic_reconfigure/Config` | 1 | 0 |
| `/locobuky/camera/depth/image_rect_raw/theora` | `theora_image_transport/Packet` | 1 | 0 |
| `/locobuky/camera/depth/image_rect_raw/theora/parameter_descriptions` | `dynamic_reconfigure/ConfigDescription` | 1 | 0 |
| `/locobuky/camera/depth/image_rect_raw/theora/parameter_updates` | `dynamic_reconfigure/Config` | 1 | 0 |
| `/locobuky/camera/depth/metadata` | `realsense2_camera/Metadata` | 1 | 0 |
| `/locobuky/camera/extrinsics/depth_to_color` | `realsense2_camera/Extrinsics` | 1 | 0 |
| `/locobuky/camera/realsense2_camera_manager/bond` | `bond/Status` | 2 | 2 |
| `/locobuky/camera/rgb_camera/auto_exposure_roi/parameter_descriptions` | `dynamic_reconfigure/ConfigDescription` | 1 | 0 |
| `/locobuky/camera/rgb_camera/auto_exposure_roi/parameter_updates` | `dynamic_reconfigure/Config` | 1 | 0 |
| `/locobuky/camera/rgb_camera/parameter_descriptions` | `dynamic_reconfigure/ConfigDescription` | 1 | 0 |
| `/locobuky/camera/rgb_camera/parameter_updates` | `dynamic_reconfigure/Config` | 1 | 0 |
| `/locobuky/camera/stereo_module/auto_exposure_roi/parameter_descriptions` | `dynamic_reconfigure/ConfigDescription` | 1 | 0 |
| `/locobuky/camera/stereo_module/auto_exposure_roi/parameter_updates` | `dynamic_reconfigure/Config` | 1 | 0 |
| `/locobuky/camera/stereo_module/parameter_descriptions` | `dynamic_reconfigure/ConfigDescription` | 1 | 0 |
| `/locobuky/camera/stereo_module/parameter_updates` | `dynamic_reconfigure/Config` | 1 | 0 |
| `/locobuky/dynamixel/joint_states` | `sensor_msgs/JointState` | 0 | 1 |
| `/locobuky/gripper/close` | `std_msgs/Empty` | 1 | 0 |
| `/locobuky/gripper/joint_states` | `sensor_msgs/JointState` | 0 | 1 |
| `/locobuky/gripper/open` | `std_msgs/Empty` | 1 | 0 |
| `/locobuky/head/commands/joint_group` | `interbotix_xs_msgs/JointGroupCommand` | 0 | 1 |
| `/locobuky/head/commands/joint_single` | `interbotix_xs_msgs/JointSingleCommand` | 0 | 1 |
| `/locobuky/head/commands/joint_trajectory` | `interbotix_xs_msgs/JointTrajectoryCommand` | 0 | 1 |
| `/locobuky/head/joint_states` | `sensor_msgs/JointState` | 1 | 2 |
| `/locobuky/head/pan` | `std_msgs/Float64` | 1 | 1 |
| `/locobuky/head/tilt` | `std_msgs/Float64` | 1 | 1 |
| `/locobuky/mobile_base/commands/controller_info` | `kobuki_msgs/ControllerInfo` | 0 | 1 |
| `/locobuky/mobile_base/commands/digital_output` | `kobuki_msgs/DigitalOutput` | 0 | 1 |
| `/locobuky/mobile_base/commands/external_power` | `kobuki_msgs/ExternalPower` | 0 | 1 |
| `/locobuky/mobile_base/commands/led1` | `kobuki_msgs/Led` | 0 | 1 |
| `/locobuky/mobile_base/commands/led2` | `kobuki_msgs/Led` | 0 | 1 |
| `/locobuky/mobile_base/commands/motor_power` | `kobuki_msgs/MotorPower` | 0 | 1 |
| `/locobuky/mobile_base/commands/reset_odometry` | `std_msgs/Empty` | 0 | 1 |
| `/locobuky/mobile_base/commands/sound` | `kobuki_msgs/Sound` | 0 | 1 |
| `/locobuky/mobile_base/commands/velocity` | `geometry_msgs/Twist` | 1 | 1 |
| `/locobuky/mobile_base/controller_info` | `kobuki_msgs/ControllerInfo` | 1 | 0 |
| `/locobuky/mobile_base/debug/raw_control_command` | `std_msgs/Int16MultiArray` | 1 | 0 |
| `/locobuky/mobile_base/debug/raw_data_command` | `std_msgs/String` | 1 | 0 |
| `/locobuky/mobile_base/debug/raw_data_stream` | `std_msgs/String` | 1 | 0 |
| `/locobuky/mobile_base/events/bumper` | `kobuki_msgs/BumperEvent` | 1 | 0 |
| `/locobuky/mobile_base/events/button` | `kobuki_msgs/ButtonEvent` | 1 | 0 |
| `/locobuky/mobile_base/events/cliff` | `kobuki_msgs/CliffEvent` | 1 | 0 |
| `/locobuky/mobile_base/events/digital_input` | `kobuki_msgs/DigitalInputEvent` | 1 | 0 |
| `/locobuky/mobile_base/events/power_system` | `kobuki_msgs/PowerSystemEvent` | 1 | 0 |
| `/locobuky/mobile_base/events/robot_state` | `kobuki_msgs/RobotStateEvent` | 1 | 0 |
| `/locobuky/mobile_base/events/wheel_drop` | `kobuki_msgs/WheelDropEvent` | 1 | 0 |
| `/locobuky/mobile_base/joint_states` | `sensor_msgs/JointState` | 1 | 0 |
| `/locobuky/mobile_base/odom` | `nav_msgs/Odometry` | 1 | 1 |
| `/locobuky/mobile_base/sensors/core` | `kobuki_msgs/SensorState` | 1 | 0 |
| `/locobuky/mobile_base/sensors/dock_ir` | `kobuki_msgs/DockInfraRed` | 1 | 0 |
| `/locobuky/mobile_base/sensors/imu_data` | `sensor_msgs/Imu` | 1 | 0 |
| `/locobuky/mobile_base/sensors/imu_data_raw` | `sensor_msgs/Imu` | 1 | 0 |
| `/locobuky/mobile_base/version_info` | `kobuki_msgs/VersionInfo` | 1 | 0 |
| `/locobuky/mobile_base_nodelet_manager/bond` | `bond/Status` | 2 | 2 |
| `/rosout` | `rosgraph_msgs/Log` | 7 | 1 |
| `/rosout_agg` | `rosgraph_msgs/Log` | 1 | 0 |
| `/tf` | `tf2_msgs/TFMessage` | 2 | 1 |
| `/tf_static` | `tf2_msgs/TFMessage` | 1 | 1 |
