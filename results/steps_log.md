# Homework 1 – SyncNet setup log (2026-12-08)

Source: https://github.com/joonson/syncnet_python (commit 907c0b5, Apr 2026)
Paper: Chung & Zisserman, "Out of time: automated lip sync in the wild", ACCV Workshops 2016.

## Steps performed
1. git clone https://github.com/joonson/syncnet_python.git
2. sh download_model.sh  -> data/syncnet_v2.model (54.6 MB), data/example.avi (1.1 MB),
   detectors/s3fd/weights/sfd_face.pth (89.8 MB)
3. Created a Python 3.10 virtual environment (uv venv) and installed the packages from
   environment-cpu.yml with pip instead of conda:
   torch 2.5.1, torchvision 0.20.1, torchaudio 2.5.1, numpy, scipy, scenedetect 0.6.7.1,
   opencv-contrib-python 4.13.0.92, python_speech_features 0.6, tqdm (+ ffmpeg)
4. python demo_syncnet.py --videofile data/example.avi --tmp_dir tmp_syncnet

## Result (CPU, ~8 s)
| Metric     | Expected (README) | Obtained |
|------------|-------------------|----------|
| AV offset  | 3                 | 3        |
| Min dist   | 5.353             | 5.338    |
| Confidence | 10.021            | 10.090   |

## Problems encountered / solutions
- No NVIDIA GPU (MacBook, Apple silicon): the current repo version falls back to CPU
  automatically (SyncNetInstance.py picks 'cuda' if available, else 'cpu'), so no code change was needed.
- requirements.txt no longer exists; dependencies are now in environment.yml / environment-cpu.yml (conda).
  Conda was not installed, so the same package versions were installed with pip into a venv.
- Network access was initially blocked in the execution environment; enabled in settings.
- download_model.sh uses wget, which macOS does not ship by default (brew install wget, or use curl -L -o).
