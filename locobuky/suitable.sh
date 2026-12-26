#!/usr/bin/env bash
# On LoCoBuky. Run from a supervised SSH login and keep the login open.
set -eo pipefail
mode=${1:-start}
case "$mode" in start|stop|status|topics) ;; *) echo "Usage: $0 [start|status|topics|stop]" >&2; exit 2;; esac
fail() { echo "$*" >&2; exit 1; }
source /opt/ros/noetic/setup.bash
source "$HOME/interbotix_ws/devel/setup.bash"
source "$HOME/interbotix_ws/src/interbotix_ros_rovers/ros-network.sh"
rospack find locobuky >/dev/null
active() { systemctl --user is-active --quiet "suit-up-$1.service"; }
if [[ $mode == topics ]]; then exec rostopic list -v; fi
if [[ $mode == status ]]; then
    for part in master camera head base; do
        printf '%s ' "$part"
        systemctl --user is-active "suit-up-$part.service" || true
    done
    exec timeout 6 rosnode list
fi
exec 9>"${XDG_RUNTIME_DIR:?Run from a user login}/suitable-launch.lock"
flock -n 9 || fail 'Another launcher is running.'
if [[ $mode == stop ]]; then
    echo 'End command sources first. Confirm the robot is stationary and the head supported.'
    read -r -p 'Type stop to shut down the drivers: ' answer
    [[ $answer == stop ]] || exit 1
    for part in base head camera master; do
        if active "$part"; then systemctl --user stop "suit-up-$part.service"; fi
    done
    exit 0
fi
# Transient services use the same environment even after a new SSH login.
setup='source /opt/ros/noetic/setup.bash && source ~/interbotix_ws/devel/setup.bash && source ~/interbotix_ws/src/interbotix_ros_rovers/ros-network.sh'
launch() {
    local unit=$1
    shift
    systemd-run --user --collect --unit="suit-up-$unit" /bin/bash -c "$setup && exec \"\$@\"" suitable "$@"
}
if ! active master; then
    if timeout 4 rosnode list >/dev/null 2>&1 || pgrep -x rosmaster >/dev/null; then
        fail 'Another ROS master is present. Check it before starting.'
    fi
    for part in camera head base; do
        if active "$part"; then fail "Existing $part service without managed master."; fi
    done
    launch master roscore
fi
for i in {1..15}; do
    if nodes=$(timeout 3 rosnode list 2>/dev/null); then break; fi
    sleep 1
done
[[ -n $nodes ]] && active master || fail 'ROS master did not become ready.'
for part in camera head base; do
    active "$part" && continue
    case $part in
        camera) prefix='/locobuky/camera/' ;;
        head) prefix='/locobuky/head/' ;;
        base) prefix='/locobuky/mobile_base' ;;
    esac
    if grep -Fq "$prefix" <<<"$nodes"; then fail "Unmanaged $part nodes detected."; fi
done
if ! active camera; then
    launch camera roslaunch locobuky robot.launch camera:=true head:=false base:=false gripper:=false
fi
timeout 35 rostopic echo -n1 /locobuky/camera/color/image_raw/header >/dev/null || fail 'No RGB frames. Check the camera.'
if ! active head || ! active base; then
    [[ -e /dev/kobuki && -e /dev/ttyDXL ]] || fail 'Check the base and head USB connections.'
    echo 'Base startup enables motors. The head can sag. Support it, clear the sweep, unplug charging cables and keep the power switch within reach.'
    echo 'Check that command sources are stopped. Drivers remain running until stopped explicitly.'
    [[ -t 0 ]] || fail 'Use an interactive SSH terminal.'
    read -r -p 'Type start when supervised and ready: ' answer
    [[ $answer == start ]] || exit 1
fi
if ! active head; then
    launch head roslaunch locobuky robot.launch camera:=false head:=true base:=false gripper:=false
fi
timeout 15 rostopic echo -n1 /locobuky/head/joint_states/header >/dev/null || fail 'No head feedback.'
if ! active base; then
    launch base roslaunch locobuky robot.launch camera:=false head:=false base:=true base_publish_tf:=true gripper:=false
fi
timeout 18 rostopic echo -n1 /locobuky/mobile_base/odom/header >/dev/null || fail 'No odometry. Check base power.'
echo 'RGB, head feedback and odometry received. Keep this login open. Check the workstation bridge next.'
