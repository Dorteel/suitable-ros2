# suit_up

This package starts with no nodes. Add as many as needed. Place custom definitions directly under `msg/`, `srv/` and `action/`. CMake discovers these during the build. Register new executables and declare any additional dependencies.

From the workspace root, use a fresh Bash shell.

```bash
source environment.bash
colcon build --packages-select suit_up --cmake-force-configure
source install/local_setup.bash
ros2 pkg prefix suit_up
colcon test --packages-select suit_up
colcon test-result --verbose
```

Update this README with the launch and verification commands, what you built or reused, and the interfaces a reviewer can inspect.

| Node | Interface name | Role and type | Purpose, units and frame |
|---|---|---|---|
