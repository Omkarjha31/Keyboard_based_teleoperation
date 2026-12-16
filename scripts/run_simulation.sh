#!/usr/bin/env bash
# ==============================================================================
# Script: run_simulation.sh
# Purpose: Launch TurtleBot3 Burger in Gazebo simulation
# ==============================================================================

# Ensure TURTLEBOT3_MODEL is set
export TURTLEBOT3_MODEL=burger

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
echo " Launching TurtleBot3 ($TURTLEBOT3_MODEL) in Gazebo..."
echo " World: turtlebot3_world.launch.py (or empty_world.launch.py)"
echo " To safely stop: Press Ctrl + C in this terminal window."
echo "=========================================================="

ros2 launch turtlebot3_gazebo empty_world.launch.py
