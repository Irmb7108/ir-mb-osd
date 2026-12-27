#!/usr/bin/env bash
set -euo pipefail

OSD_DIR="/usr/lib/qt6/qml/org/kde/plasma/workspace/osd"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="${HOME}/.local/share/ir-mb-osd"

mkdir -p "${BACKUP_DIR}"
cp "${SCRIPT_DIR}/Osd.qml" "${SCRIPT_DIR}/OsdItem.qml" "${BACKUP_DIR}/"

for f in qmldir Osd.qml OsdItem.qml; do
  if [[ ! -f "${OSD_DIR}/${f}.bak" ]]; then
    sudo cp "${OSD_DIR}/${f}" "${OSD_DIR}/${f}.bak"
  fi
done

sudo sed -i "/^prefer /d" "${OSD_DIR}/qmldir"
sudo cp "${SCRIPT_DIR}/Osd.qml" "${SCRIPT_DIR}/OsdItem.qml" "${OSD_DIR}/"
systemctl --user restart plasma-plasmashell
echo "OK: ir-mb-osd installed!"
