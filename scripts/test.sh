#!/usr/bin/env bash
echo "-------------------"
echo $LANG

eval "$(micromamba shell hook --shell bash)"
micromamba activate math
python scripts/do.py

echo $LANG
echo "-------------------"
