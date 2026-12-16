#!/usr/bin/env bash
# ==============================================================================
# Script: verify_topics.sh
# Purpose: Inspect active ROS 2 topics and verify velocity commands
# ==============================================================================

if [ -d /opt/ros ]; then
    DISTRO=$(ls /opt/ros | head -n 1)
    if [ -f "/opt/ros/$DISTRO/setup.bash" ]; then
        source "/opt/ros/$DISTRO/setup.bash"
    fi
fi

if ! command -v ros2 &>/dev/null; then
    echo "[!] Error: 'ros2' command not found."
    exit 1
fi

echo "=========================================================="
echo " 1. Active ROS 2 Nodes:"
echo "----------------------------------------------------------"
ros2 node list

echo -e "\n=========================================================="
echo " 2. Active ROS 2 Topics:"
echo "----------------------------------------------------------"
ros2 topic list

echo -e "\n=========================================================="
echo " 3. Inspection of /cmd_vel Topic:"
echo "----------------------------------------------------------"
ros2 topic info /cmd_vel

echo -e "\n=========================================================="
echo " 4. Current Velocity Output on /cmd_vel (Echoing 1 message):"
echo "    (Send a keyboard key in the teleop terminal if waiting)"
echo "----------------------------------------------------------"
ros2 topic echo /cmd_vel --once
