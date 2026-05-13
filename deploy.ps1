$ErrorActionPreference = "Stop"

$PYTHON = "C:\Users\Jayro\Desktop\Personnel\CameraMC\pc-image-processing\.venv\Scripts\python.exe"
$PORT = "COM3"

Write-Host "Deploying to ESP32 on $PORT..."

& $PYTHON -m mpremote connect $PORT fs cp main.py :main.py
Write-Host "Uploaded main.py"

& $PYTHON -m mpremote connect $PORT reset
Write-Host "ESP32 reset. Deployment complete."