#!/usr/bin/env bash
echo "-------------------"
echo $LANG

eval "$(micromamba shell hook --shell bash)"
micromamba activate music
python scripts/do.py

echo $LANG
echo "-------------------"
