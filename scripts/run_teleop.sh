#!/usr/bin/env bash
# ==============================================================================
# Script: run_teleop.sh
# Purpose: Start keyboard teleoperation node for TurtleBot3
# ==============================================================================

# Determine installed ROS 2 distro
if [ -d /opt/ros ]; then
    DISTRO=$(ls /opt/ros | head -n 1)
    if [ -f "/opt/ros/$DISTRO/setup.bash" ]; then
        source "/opt/ros/$DISTRO/setup.bash"
        echo "[+] Sourced ROS 2 $DISTRO environment."
    fi
fi

if ! command -v ros2 &>/dev/null; then
    echo "[!] Error: 'ros2' command not found. Please install ROS 2 and source setup.bash first."
    exit 1
fi

echo "=========================================================="
echo " Starting teleop_twist_keyboard for TurtleBot3"
echo " Topic Target: /cmd_vel"
echo " Controls:"
echo "   i : Forward           , : Backward"
echo "   j : Turn Left         l : Turn Right"
echo "   k : Stop (Zero Vel)   q/z : Increase/Decrease Max Speed"
echo "   w/x : Linear Speed +/-  e/c : Angular Speed +/-"
echo "   Ctrl + C : Quit teleop node"
echo "=========================================================="

ros2 run teleop_twist_keyboard teleop_twist_keyboard --ros-args -p stamped:=true -r cmd_vel:=/cmd_vel
