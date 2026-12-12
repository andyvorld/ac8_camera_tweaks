#!/usr/bin/env python3
import os
import zipfile

VERSION = "1.0.0"
SRC_DIR = "./CameraTweaks"

os.makedirs("out", exist_ok=True)
with zipfile.ZipFile(f"./out/CameraTweaks_{VERSION}.zip", "w", zipfile.ZIP_DEFLATED) as zf:
    for root, dirs, files in os.walk(SRC_DIR):
        for file in files:
            if file == "enabled.txt":
                continue

            fullpath = os.path.join(root, file)
            relpath = os.path.join("CameraTweaks", os.path.relpath(fullpath, SRC_DIR))

            zf.write(fullpath, relpath)
