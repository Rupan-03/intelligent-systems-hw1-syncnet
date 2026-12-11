#!/bin/bash
# Homework 1 - runs the SyncNet demo natively on macOS and saves a screenshot of this window.
HW="$(cd "$(dirname "$0")" && pwd)"
cd "$HW/syncnet_python" || exit 1
mkdir -p "$HW/results"
PY=""
for c in python3.12 python3.11 python3.10 python3.13 python3; do command -v $c >/dev/null 2>&1 && { PY=$c; break; }; done
[ -z "$PY" ] && { echo "Python 3 not found"; read -n1; exit 1; }
if [ ! -x .venv_mac/bin/python ]; then
  echo ">>> Creating virtual environment with $PY"
  $PY -m venv .venv_mac || { echo "venv failed"; read -n1; exit 1; }
  source .venv_mac/bin/activate
  pip install -q --upgrade pip
  echo ">>> Installing packages (first run takes a few minutes)"
  pip install -q torch numpy scipy scenedetect==0.6.7.1 opencv-contrib-python python_speech_features tqdm imageio-ffmpeg || { echo "pip failed"; read -n1; exit 1; }
  ln -sf "$(python -c 'import imageio_ffmpeg;print(imageio_ffmpeg.get_ffmpeg_exe())')" .venv_mac/bin/ffmpeg
else
  source .venv_mac/bin/activate
fi
clear
{ echo "=== Homework 1 - SyncNet demo on $(sw_vers -productName) $(sw_vers -productVersion), $(uname -m) ==="
  echo "Date: $(date)"
  python -c "import sys,torch,cv2;print('Python',sys.version.split()[0],'| PyTorch',torch.__version__,'| OpenCV',cv2.__version__,'| CUDA:',torch.cuda.is_available())"
  echo "$ python demo_syncnet.py --videofile data/example.avi --tmp_dir tmp_mac"
} | tee "$HW/results/mac_run_log.txt"
python demo_syncnet.py --videofile data/example.avi --tmp_dir tmp_mac 2>&1 | tee -a "$HW/results/mac_run_log.txt" | grep -E "INFO|Error|error" 
echo "=== Finished ===" | tee -a "$HW/results/mac_run_log.txt"
sleep 1
WID=$(osascript -e 'tell application "Terminal" to id of front window' 2>/dev/null)
if [ -n "$WID" ]; then screencapture -x -o -l"$WID" "$HW/results/terminal_screenshot.png"; else screencapture -x "$HW/results/terminal_screenshot.png"; fi
ls -la "$HW/results/terminal_screenshot.png" && echo "Screenshot saved to results/terminal_screenshot.png"
