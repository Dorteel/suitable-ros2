# LoCoBuky operator setup

The robot runs ROS 1 Noetic. The workstation runs the existing `locobot_bridge`, ROS 2 Jazzy, the dashboard and the agent. The workstation requires Git, Node.js 18.18+ and npm.

## Robot terminal

The robot already has `~/suitable.sh`. For another identically configured robot, install this branch's `locobuky/suitable.sh` as an executable in the robot user's home. It expects the existing `interbotix_ws`, `locobuky` launch package, ROS networking script, USB device aliases and systemd user services.

1. SSH to the robot with your usual login. Run `~/suitable.sh status` to see the current services.
2. Run `~/suitable.sh`. It reuses managed drivers and checks feedback. A cold launch starts the master and camera first. Before enabling the head or base, it asks the operator to confirm supervision. The head can sag and base startup enables motors.
3. Keep the SSH login open. Use `~/suitable.sh topics` for current ROS 1 registrations. On failure check `journalctl --user -u suit-up-camera -n 20`, substituting the failing unit. Previously started units may still be running.

## Workstation terminal

In the operator’s LoCoBuky checkout, run `./locobuky/bridge.sh` before opening the agent workspace. The launcher uses the operator's prebuilt bridge bundle in `../.infrastructure` relative to the parent repository. To use it elsewhere, set `SUITABLE_BRIDGE_DIR` to its absolute path. Its `setup.bash` and `start.bash` must point to the current robot. This Git checkout alone does not install ROS, hardware drivers or the bridge build.

`./locobuky/bridge.sh` reuses the active user service. If stopped, it checks for competing publishers and bridges before starting one instance. It samples the graph without issuing commands, requires advancing RGB, calibration, head feedback and odometry, and writes `runs/topics.md` locally. Compare with the [reference inventory](topics.md).

## Capabilities and limits

- RGB and depth arrive as separate streams. Message delivery alone does not establish depth accuracy.
- Head pan and tilt accept absolute angles in radians, one axis at a time. The driver releases torque after a command. Joint feedback provides the observed angle. The ROS 1 look-left, look-right and look-ahead services stay on the robot.
- A camera-relative gaze tool could use image coordinates, intrinsics and joint feedback. Targeting a point in room coordinates also requires the missing camera-to-base transform and a pose estimate.
- The base accepts a full Twist. The current bridge does not enforce rotation-only motion. Verify independent motion limits and emergency stopping before allowing agent commands. The startup checks do not authorize movement.
- Gripper endpoints may be visible while the driver is disabled. The arm and lidar are outside this launch configuration.

## Shutdown

End agent commands first. Confirm the robot is stationary and support the head. Stop the workstation bridge with `systemctl --user stop suit-up-bridge`. Run `~/suitable.sh stop` on the robot before closing SSH. Stopping the dashboard or bridge alone does not stop the robot.
