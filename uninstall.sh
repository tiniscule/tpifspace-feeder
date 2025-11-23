#!/bin/bash
set -x

IPATH=/usr/local/share/tpifspace

systemctl disable --now tpifspace-mlat
systemctl disable --now tpifspace-feed

# We no longer offer to install the 1090 interface, but leaving this here for reference
# if [[ -d /usr/local/share/tar1090/html-tpifspace ]]; then
#     bash /usr/local/share/tar1090/uninstall.sh tpifspace
# fi

rm -f /lib/systemd/system/tpifspace-mlat.service
rm -f /lib/systemd/system/tpifspace-feed.service

cp -f "$IPATH/tpifspace-uuid" /tmp/tpifspace-uuid
rm -rf "$IPATH"
mkdir -p "$IPATH"
mv -f /tmp/tpifspace-uuid "$IPATH/tpifspace-uuid"

set +x

echo -----
echo "tpif.space feed scripts have been uninstalled!"
