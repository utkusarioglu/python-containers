#!/usr/bin/env bash
echo "-------------------"
echo $LANG
env_name=${1:?"Env name needs to be the first param"}

eval "$(micromamba shell hook --shell bash)"
micromamba activate $env_name
python scripts/do.py > /github/workspace/output.log

ls -al

echo $LANG
echo "-------------------"
