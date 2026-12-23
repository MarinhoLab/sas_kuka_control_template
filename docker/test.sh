#!/bin/bash
# Load every launch file and script of the installed package. Nothing is started.
set -e

PREFIX=$(ros2 pkg prefix sas_kuka_control_template)

for file in "$PREFIX"/share/sas_kuka_control_template/launch/*.py; do
  echo "== $file"
  ros2 launch "$file" --show-args
done

for file in "$PREFIX"/lib/sas_kuka_control_template/*.py; do
  echo "== $file"
  # With another name than __main__, only the imports and definitions run
  python3 -c "import runpy, sys; runpy.run_path(sys.argv[1], run_name='test')" "$file"
done
