#!/usr/bin/env python3
import os
import zipfile

# VERSION = "1.0.0"
# SRC_DIR = "./CameraTweaks"

mods = [
    ("CameraTweaks", "1.0.0"),
    ("DifficultyTweaks", "1.0.0"),
]

def package(modName, version):
    srcDir = f'./{modName}'
    os.makedirs("out", exist_ok=True)
    with zipfile.ZipFile(f"./out/{modName}_{version}.zip", "w", zipfile.ZIP_DEFLATED) as zf:
        for root, _, files in os.walk(srcDir):
            for file in files:
                if file == "enabled.txt":
                    continue

                fullpath = os.path.join(root, file)
                relpath = os.path.join(f"{modName}", os.path.relpath(fullpath, srcDir))

                zf.write(fullpath, relpath)

for mod in mods:
    package(*mod)
