#!/usr/bin/env bash
# ==============================================================================
# Script: check_env.sh
# Purpose: Inspect local system environment for ROS 2, Gazebo, and TurtleBot3
# ==============================================================================

set -e

echo "=========================================================="
echo "    ROS 2 & TurtleBot3 Teleoperation Environment Check    "
echo "=========================================================="

# 1. Check OS Version
if [ -f /etc/os-release ]; then
    . /etc/os-release
    echo "[✓] OS Detected: $PRETTY_NAME (Codename: $VERSION_CODENAME)"
else
    echo "[✗] Unable to detect OS distribution."
fi

# 2. Check ROS 2 Distro Installation
echo -e "\nChecking ROS 2 Installations in /opt/ros/:"
if [ -d /opt/ros ] && [ "$(ls -A /opt/ros 2>/dev/null)" ]; then
    INSTALLED_DISTROS=$(ls /opt/ros)
    echo "[✓] Found ROS 2 Distribution(s): $INSTALLED_DISTROS"
    # Detect current ROS_DISTRO environment variable or set default
    if [ -z "$ROS_DISTRO" ]; then
        DETECTED_DISTRO=$(echo "$INSTALLED_DISTROS" | head -n 1)
        echo "    ROS_DISTRO not exported in current shell. Sourcing /opt/ros/$DETECTED_DISTRO/setup.bash"
        source "/opt/ros/$DETECTED_DISTRO/setup.bash"
    else
        echo "    Current active ROS_DISTRO=$ROS_DISTRO"
    fi
else
    echo "[✗] No ROS 2 installation found in /opt/ros."
    echo "    Please run: bash scripts/install_dependencies.sh"
fi

# 3. Check CLI tools
echo -e "\nChecking ROS 2 CLI & Simulator tools:"
if command -v ros2 &>/dev/null; then
    echo "[✓] ros2 is installed at: $(which ros2)"
else
    echo "[✗] ros2 is NOT installed."
fi

if command -v gz &>/dev/null; then
    echo "[✓] Gazebo Simulator (gz) is installed at: $(which gz)"
elif command -v gazebo &>/dev/null; then
    echo "[✓] Gazebo Classic (gazebo) is installed at: $(which gazebo)"
else
    echo "[✗] Gazebo simulator (gz or gazebo) is NOT installed."
fi

# 4. Check teleop_twist_keyboard and turtlebot3 packages (if ros2 is available)
if command -v ros2 &>/dev/null; then
    echo -e "\nChecking ROS 2 Packages:"
    if ros2 pkg list 2>/dev/null | grep -q "teleop_twist_keyboard"; then
        echo "[✓] teleop_twist_keyboard is available."
    else
        echo "[✗] teleop_twist_keyboard package is missing."
    fi

    if ros2 pkg list 2>/dev/null | grep -q "turtlebot3_gazebo"; then
        echo "[✓] turtlebot3_gazebo is available."
    else
        echo "[✗] turtlebot3_gazebo package is missing."
    fi
fi

# 5. Check TurtleBot3 Model Variable
echo -e "\nChecking Environment Variables:"
if [ -n "$TURTLEBOT3_MODEL" ]; then
    echo "[✓] TURTLEBOT3_MODEL is set to: $TURTLEBOT3_MODEL"
else
    echo "[!] TURTLEBOT3_MODEL is NOT set. Remember to run: export TURTLEBOT3_MODEL=burger"
fi

echo "=========================================================="
