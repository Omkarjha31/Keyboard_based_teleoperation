#!/usr/bin/env bash
# ==============================================================================
# Script: install_dependencies.sh
# Purpose: Automatically detect Ubuntu version and install compatible ROS 2,
#          Gazebo, TurtleBot3 simulation, and teleop packages.
# ==============================================================================

set -e

echo "=== ROS 2 & TurtleBot3 Automated Dependency Installer ==="

# Check sudo access
if ! sudo -v &>/dev/null; then
    echo "[!] Sudo password authentication required to install system packages."
    sudo -v
fi

# Detect Ubuntu Codename
. /etc/os-release
echo "[+] Detected Ubuntu Version: $PRETTY_NAME ($VERSION_CODENAME)"

case "$VERSION_CODENAME" in
    "resolute")
        TARGET_DISTRO="lyrical"
        ;;
    "noble")
        TARGET_DISTRO="jazzy"
        ;;
    "jammy")
        TARGET_DISTRO="humble"
        ;;
    *)
        echo "[!] Unsupported or unknown Ubuntu codename '$VERSION_CODENAME'."
        echo "    Defaulting to 'jazzy' (or check ROS 2 documentation for your release)."
        TARGET_DISTRO="jazzy"
        ;;
esac

echo "[+] Target ROS 2 Distribution: ROS 2 $TARGET_DISTRO"

# 1. Update package lists and install prerequisite utilities
echo "[1/4] Installing repository management tools and curl..."
sudo apt-get update -y
sudo apt-get install -y curl gnupg2 lsb-release software-properties-common

# 2. Add ROS 2 GPG Key
echo "[2/4] Adding official ROS 2 GPG Key..."
sudo mkdir -p /usr/share/keyrings
curl -sSL https://raw.githubusercontent.com/ros/rosdistro/master/ros.key | sudo gpg --dearmor --yes -o /usr/share/keyrings/ros-archive-keyring.gpg

# 3. Add ROS 2 Apt Repository
echo "[3/4] Adding ROS 2 apt repository for $VERSION_CODENAME..."
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/ros-archive-keyring.gpg] http://packages.ros.org/ros2/ubuntu $VERSION_CODENAME main" | sudo tee /etc/apt/sources.list.d/ros2.list > /dev/null

sudo apt-get update -y

# 4. Install ROS 2 Desktop and required packages
echo "[4/4] Installing ROS 2 $TARGET_DISTRO and TurtleBot3 simulation packages..."
sudo apt-get install -y \
    ros-${TARGET_DISTRO}-ros-base \
    ros-${TARGET_DISTRO}-turtlebot3-gazebo \
    ros-${TARGET_DISTRO}-teleop-twist-keyboard \
    ros-${TARGET_DISTRO}-ros-gz

echo ""
echo "=========================================================="
echo " Installation Complete!"
echo " Recommended commands to add to ~/.bashrc:"
echo "   source /opt/ros/${TARGET_DISTRO}/setup.bash"
echo "   export TURTLEBOT3_MODEL=burger"
echo "=========================================================="
