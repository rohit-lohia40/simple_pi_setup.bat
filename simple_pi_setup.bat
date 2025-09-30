@echo off
echo 🍓 Simple Raspberry Pi Setup
echo ========================

set /p PI_IP="Enter Pi IP address: "
set /p PI_USER="Enter Pi username (default pi): "
if "%PI_USER%"=="" set PI_USER=pi

echo.
echo 📦 Creating project package...
tar -czf project.tar.gz --exclude=venv --exclude=__pycache__ --exclude=.git .

echo 📡 Copying to Pi...
scp project.tar.gz %PI_USER%@%PI_IP%:/home/%PI_USER%/

echo 🔧 Setting up on Pi...
ssh %PI_USER%@%PI_IP% "cd /home/%PI_USER% && tar -xzf project.tar.gz && cd major* && sudo apt update && sudo apt install python3-pip python3-venv -y && python3 -m venv venv && source venv/bin/activate && pip install flask opencv-python numpy face-recognition pyzbar qrcode[pil] pillow"

echo.
echo ✅ Setup Complete!
echo 🌐 Access at: http://%PI_IP%:5000
echo 🔧 SSH: ssh %PI_USER%@%PI_IP%
echo.
pause