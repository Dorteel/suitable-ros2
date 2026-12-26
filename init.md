# Robot setup

Run in each Bash shell from the workspace root.

```bash
source environment.bash
ros2 node info /locobot_camera_bridge
```

ROS 2 Jazzy · Domain 42 · RealSense D435 · Kobuki base

Topics below use the prefix `/locobuky/`.

| Input | Topics |
|---|---|
| RGB | `camera/color/image_raw`, `camera/color/camera_info` |
| Depth | `camera/depth/image_rect_raw`, `camera/depth/camera_info` |
| Head and base | `head/joint_states`, `mobile_base/odom` |

- Check timestamps. RGB and depth are unaligned. Verify depth accuracy.
- Check `/tf` and `/tf_static`. The base-to-camera transform was missing at setup.
- Live controls require [permission](AGENTS.md). `head/pan` and `head/tilt` take absolute radians. On `mobile_base/commands/velocity`, only `angular.z` (rad/s) may be nonzero.
- Stopping the bridge sends no stop command.
