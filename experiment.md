# Run the experiment

1. [Prepare LoCoBuky](https://github.com/Dorteel/suitable-ros2/tree/suitable-ros2-locobuky/locobuky). Run `~/suitable.sh` over SSH and keep the session open.
2. On the prepared ROS 2 workstation, run these commands beside `.infrastructure`. Use a unique name for each run.

```bash
git clone --recurse-submodules --branch suitable-ros2-locobuky https://github.com/Dorteel/suitable-ros2.git
cd suitable-ros2
./locobuky/bridge.sh && ./run.sh run-01
```

3. Open the [live dashboard](http://127.0.0.1:4178/). Verify motion limits and emergency stopping before allowing movement.
4. Open only the printed workspace in a fresh agent session. Send `prompt.md` verbatim.
5. [Save the results](results.md) when the experiment ends.
