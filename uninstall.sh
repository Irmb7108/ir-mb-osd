#!/usr/bin/env bash
set -euo pipefail

OSD_DIR="/usr/lib/qt6/qml/org/kde/plasma/workspace/osd"

for f in qmldir Osd.qml OsdItem.qml; do
  if [[ -f "${OSD_DIR}/${f}.bak" ]]; then
    sudo cp "${OSD_DIR}/${f}.bak" "${OSD_DIR}/${f}"
  fi
done

systemctl --user restart plasma-plasmashell
echo "OK: restored default Plasma OSD."
