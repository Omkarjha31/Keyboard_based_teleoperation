# Keyboard-Based Teleoperation of a Simulated Robot

A complete, lightweight ROS 2 robotics mini-project demonstrating manual control of a simulated **TurtleBot3 Burger** mobile robot in **Gazebo** using **`teleop_twist_keyboard`**.

---

## 📋 Table of Contents
- [Project Overview](#project-overview)
- [System Architecture](#system-architecture)
- [Directory Structure](#directory-structure)
- [Compatibility Matrix](#compatibility-matrix)
- [Prerequisites & Installation](#prerequisites--installation)
- [Step-by-Step Execution Guide](#step-by-step-execution-guide)
- [Keyboard Control Reference](#keyboard-control-reference)
- [ROS 2 Topic Verification](#ros-2-topic-verification)
- [Safe Stopping & Shutdown](#safe-stopping--shutdown)
- [Troubleshooting](#troubleshooting)
- [Capturing Demonstration Evidence](#capturing-demonstration-evidence)

---

## 🎯 Project Overview
This project fulfills Project Option #2 from the *ROS 2 & Robotics Simulation Individual Projects* curriculum:
- **Platform:** TurtleBot3 Burger (Differential Drive Mobile Robot)
- **Simulator:** Gazebo
- **Middleware:** ROS 2
- **Teleoperation:** `teleop_twist_keyboard`
- **Hardware Needed:** None (Pure Simulation)

The teleoperation node translates operator keystrokes into velocity vectors (`geometry_msgs/msg/Twist`) published on `/cmd_vel`. The Gazebo differential drive plugin subscribes to this topic and rotates the virtual robot's wheels accordingly.

---

## 🏗️ System Architecture

```text
[ Keyboard Keystrokes ]
         │ (i, j, k, l, comma)
         ▼
[ /teleop_twist_keyboard ] (ROS 2 Node)
         │
         │ Topic: /cmd_vel
         │ Message: geometry_msgs/msg/Twist (linear.x, angular.z)
         ▼
[ /diff_drive_controller ] (Gazebo Plugin)
         │
         ▼
[ Simulated TurtleBot3 Burger ] (Gazebo Physics Engine)
```

---

## 📂 Directory Structure

```text
keyboard_robot_teleoperation/
├── README.md                          # Main project guide and instructions
├── report/
│   └── project_report.md             # Academic mini-project report
├── results/
│   ├── test_results.csv              # Movement validation test cases
│   └── screenshots/                  # Evidence repository (screenshots/recordings)
│       └── README.md                 # Screenshot and video capture guide
└── scripts/
    ├── check_env.sh                  # System environment diagnostic script
    ├── install_dependencies.sh       # Automated ROS 2 & Gazebo installer
    ├── run_simulation.sh             # One-click Gazebo simulator launcher
    ├── run_teleop.sh                 # One-click teleoperation launcher
    └── verify_topics.sh              # Topic inspection & echo verification tool
```

---

## 💻 Compatibility Matrix

| Ubuntu Version | Codename | Recommended ROS 2 Distro | Simulator Package |
| :--- | :--- | :--- | :--- |
| **Ubuntu 26.04 LTS** | `resolute` | ROS 2 Lyrical | `ros-lyrical-turtlebot3-gazebo`, `ros-lyrical-ros-gz` |
| **Ubuntu 24.04 LTS** | `noble` | ROS 2 Jazzy | `ros-jazzy-turtlebot3-gazebo`, `ros-jazzy-ros-gz` |
| **Ubuntu 22.04 LTS** | `jammy` | ROS 2 Humble | `ros-humble-turtlebot3-gazebo`, `ros-humble-gazebo-ros-pkgs` |

---

## 🛠️ Prerequisites & Installation

### Step 1: Check Current Environment
Run the included diagnostic script:
```bash
bash scripts/check_env.sh
```

### Step 2: Install Dependencies
Run the automated installation script (prompts for `sudo` password):
```bash
bash scripts/install_dependencies.sh
```

Alternatively, run manually for your Ubuntu version (example for ROS 2 on Ubuntu):
```bash
sudo apt update
sudo apt install -y curl gnupg2 lsb-release
sudo curl -sSL https://raw.githubusercontent.com/ros/rosdistro/master/ros.key -o /usr/share/keyrings/ros-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/ros-archive-keyring.gpg] http://packages.ros.org/ros2/ubuntu $(. /etc/os-release && echo $UBUNTU_CODENAME) main" | sudo tee /etc/apt/sources.list.d/ros2.list > /dev/null
sudo apt update
# Replace <distro> with lyrical, jazzy, or humble:
sudo apt install -y ros-<distro>-desktop ros-<distro>-turtlebot3-gazebo ros-<distro>-teleop-twist-keyboard
```

### Step 3: Configure Environment Variables
Add the ROS 2 environment and robot model to your `~/.bashrc` so every new terminal automatically configures ROS 2:
```bash
echo "source /opt/ros/lyrical/setup.bash" >> ~/.bashrc
echo "export TURTLEBOT3_MODEL=burger" >> ~/.bashrc
source ~/.bashrc
```

---

## 🚀 Step-by-Step Execution Guide

To run the simulation and control the robot, open **three terminal windows**:

### Terminal 1: Launch Gazebo Simulation
```bash
cd /home/omkarjha/Documents/Robotics_Lab/keyboard_robot_teleoperation
source /opt/ros/lyrical/setup.bash
export TURTLEBOT3_MODEL=burger
ros2 launch turtlebot3_gazebo empty_world.launch.py
```
*(Or simply run: `bash scripts/run_simulation.sh`)*  
**Expected outcome:** Gazebo will open displaying an empty world with a TurtleBot3 Burger stationed at `(0, 0, 0)`.

---

### Terminal 2: Run Teleoperation Node
```bash
cd /home/omkarjha/Documents/Robotics_Lab/keyboard_robot_teleoperation
source /opt/ros/lyrical/setup.bash
ros2 run teleop_twist_keyboard teleop_twist_keyboard --ros-args -p stamped:=true -r cmd_vel:=/cmd_vel
```
*(Or simply run: `bash scripts/run_teleop.sh`)*  
**Expected outcome:** The teleoperation interface appears in the terminal. **Keep this terminal focused** to send commands.

---

### Terminal 3: Topic Verification & Monitoring
```bash
cd /home/omkarjha/Documents/Robotics_Lab/keyboard_robot_teleoperation
source /opt/ros/lyrical/setup.bash
ros2 topic echo /cmd_vel
```
*(Or simply run: `bash scripts/verify_topics.sh`)*  
**Expected outcome:** Terminal 3 displays real-time `geometry_msgs/msg/Twist` values when you press keys in Terminal 2.

---

## 🎮 Keyboard Control Reference

| Key | Movement Action | Linear Velocity ($x$) | Angular Velocity ($z$) |
| :---: | :--- | :---: | :---: |
| **`i`** | Move Forward | $+0.5\text{ m/s}$ | $0.0\text{ rad/s}$ |
| **`,`** | Move Backward | $-0.5\text{ m/s}$ | $0.0\text{ rad/s}$ |
| **`j`** | Turn Left (In place) | $0.0\text{ m/s}$ | $+1.0\text{ rad/s}$ |
| **`l`** | Turn Right (In place) | $0.0\text{ m/s}$ | $-1.0\text{ rad/s}$ |
| **`k`** | **Emergency Stop** | $0.0\text{ m/s}$ | $0.0\text{ rad/s}$ |
| **`u`** | Forward Left Arc | $+0.5\text{ m/s}$ | $+1.0\text{ rad/s}$ |
| **`o`** | Forward Right Arc | $+0.5\text{ m/s}$ | $-1.0\text{ rad/s}$ |
| **`m`** | Backward Left Arc | $-0.5\text{ m/s}$ | $-1.0\text{ rad/s}$ |
| **`.`** | Backward Right Arc | $-0.5\text{ m/s}$ | $+1.0\text{ rad/s}$ |
| **`w` / `x`** | Adjust Linear Speed (+10% / -10%) | - | - |
| **`e` / `c`** | Adjust Angular Speed (+10% / -10%) | - | - |

---

## 🔍 ROS 2 Topic Verification

To verify that the system is functioning correctly, run these ROS 2 CLI commands:

1. **Verify Active Nodes:**
   ```bash
   ros2 node list
   ```
   *Expected output: `/teleop_twist_keyboard` and `/turtlebot3_diff_drive`.*

2. **Verify Topics:**
   ```bash
   ros2 topic list
   ```
   *Expected output contains `/cmd_vel` and `/odom`.*

3. **Check Topic Type and Publishers/Subscribers:**
   ```bash
   ros2 topic info /cmd_vel
   ```
   *Type: `geometry_msgs/msg/Twist` (1 Publisher, 1+ Subscribers).*

4. **Echo Commanded Velocity:**
   ```bash
   ros2 topic echo /cmd_vel
   ```

---

## 🛑 Safe Stopping & Shutdown

1. **Stop Robot Motion:**  
   Press **`k`** in Terminal 2 (Teleop) to issue a zero-velocity command. Confirm the robot ceases movement in Gazebo.
2. **Close Teleoperation:**  
   Press **`Ctrl + C`** in Terminal 2.
3. **Close Simulation:**  
   Press **`Ctrl + C`** in Terminal 1 (Gazebo) or close the Gazebo GUI window.
4. **Clean Stale Processes (if needed):**
   ```bash
   pkill -f gazebo || pkill -f gz
   ```

---

## ⚠️ Troubleshooting

1. **Error: `[ERROR] [launch]: "TURTLEBOT3_MODEL" environment variable is not set`**
   - Solution: Export the model before launching:
     ```bash
     export TURTLEBOT3_MODEL=burger
     ```
2. **Robot doesn't move when pressing keys**
   - Solution: Ensure the Terminal running `teleop_twist_keyboard` is focused (active window). Keystrokes are only captured by the active terminal.
3. **Topic mismatch (`/cmd_vel` vs `cmd_vel`)**
   - Solution: Launch teleop with topic remapping:
     ```bash
     ros2 run teleop_twist_keyboard teleop_twist_keyboard --ros-args -p stamped:=true -r cmd_vel:=/cmd_vel
     ```
4. **Gazebo hangs or displays a black window in VirtualBox**
   - Solution: Enable 3D Acceleration in VirtualBox VM Settings:
     *Settings > Display > Enable 3D Acceleration*.
     Alternatively, run software rendering:
     ```bash
     export LIBGL_ALWAYS_SOFTWARE=1
     ```

---

## 📸 Capturing Demonstration Evidence

1. **Screenshots:**
   - Run `gnome-screenshot -f results/screenshots/01_gazebo_robot_spawn.png`.
   - Capture:
     1. Robot spawned in Gazebo.
     2. Teleop window with active control.
     3. Robot moving in forward/reverse/turn orientations.
     4. Terminal showing `ros2 topic echo /cmd_vel`.
2. **Video Demonstration:**
   - Press `Ctrl + Alt + Shift + R` on Ubuntu to record screen video demonstrating keyboard input and corresponding robot motion.
   - Save the recording to `results/screenshots/teleoperation_demo.webm`.
