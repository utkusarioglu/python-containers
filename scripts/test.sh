#!/usr/bin/env bash
echo "-------------------"
echo $LANG
env_name=($(cat .github/workflows/build.wfc.yml | yq '.jobs.matrix-prep.strategy.matrix.images[] | select(.enabled) | .environment_name'))

echo "Env count: ${#env_name[@]}"
echo "Envs: ${env_name[@]}"

if [ ${#env_name[@]} != 1 ]; then
  echo "Error: Only one environment needs to be building for this script to work"
  exit 1
fi

eval "$(micromamba shell hook --shell bash)"
micromamba activate ${env_name[0]}
python scripts/do.py

echo $LANG
echo "-------------------"
