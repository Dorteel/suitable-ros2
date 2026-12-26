# Suit Up

Claude builds and operates a ROS 2 cognitive architecture to map a room. [Experiment guide](experiment.md) · [LoCoBuky setup and topics](https://github.com/Dorteel/suitable-ros2/tree/suitable-ros2-locobuky/locobuky)

1. Use the prepared ROS 2 Jazzy workstation with Git, Node.js 18.18+, npm and the local bridge build.
2. In an SSH terminal on the robot, run `~/suitable.sh` under supervision. Keep the login open.
3. On the workstation, clone beside the prepared `.infrastructure` directory. Replace `claude-opus` with your model and run name.

```bash
git clone --recurse-submodules --branch suitable-ros2-locobuky https://github.com/Dorteel/suitable-ros2.git
cd suitable-ros2
./locobuky/bridge.sh && ./game.sh claude-opus
```

4. Leave the terminal running. Open [the dashboard](http://127.0.0.1:4178/) and check the watched path. The launcher installs dashboard dependencies and connects the new workspace.
5. Verify independent motion limits and emergency stopping before allowing movement. Open only the printed workspace in a fresh Claude session. Send the exact text of its `prompt.md`.
6. **Live run** follows each completed map and graph. Use **Connect folder** to change games, the slider to rewind and **Latest** to resume.

Repeat the last command with a fresh name for each game. [Save the branch](experiment.md#save-the-game) when finished.
