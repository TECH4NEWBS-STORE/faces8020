#!/bin/sh
# Updates the package under a face that is still running from the old folder. All faces must look the
# same from the old path as from the new one. Needs the earlier RPMs in dist/; versions side by side.
cd "$(dirname "$0")"; W=$(mktemp -d); trap 'rm -rf "$W"' EXIT
new=$(ls ../dist/harbour-faces8020-*.rpm | sort -V | tail -1); V=$(rpm -qp --qf '%{version}' "$new")
unpack() { mkdir -p "$2"; rpm2cpio "$1" | (cd "$2" && cpio -idm --quiet && mv usr/share/harbour-faces8020/face . && rm -r usr)
  find "$2/face" -type f -path '*/sources/*' | xargs sed -i -e 's/WallClock\.Minute/1/' -e 's/BatteryStatus\.Connected/1/' -e 's/DBus\.SessionBus/0/'; }
one() {
  d=$W/$1; mkdir -p "$d/out"; unpack "../dist/harbour-faces8020-$1-1.noarch.rpm" "$d/a"; unpack "$new" "$d/b"; cp -r stubs "$d/"
  mkdir "$d/old"; cp "$d/a/face/$1/Themes.js" "$d/old/"; sed -e "s/\"OLD\"/\"$1\"/" -e "s/\"NEW\"/\"$V\"/" update.qml > "$d/t.qml"
  podman run --rm -v "$d":/t:z -v "$d/out":/out:z -w /t -e LANG=C.UTF-8 localhost/pod8020-qt56 sh -c "dbus-uuidgen > /etc/machine-id; mkdir /live; cp -r a/face /live/
    (while [ ! -f /out/before.png ]; do sleep 0.1; done; rm -rf /live/face; cp -r b/face /live/; echo yes > /live/replaced) &
    timeout 50 xvfb-run -a -w 1 -s '-screen 0 1280x1100x24 +extension GLX +render' stdbuf -oL -eL /usr/lib64/qt5/bin/qmltestrunner -import /t/stubs -input t.qml" > "$d/log" 2>&1; r=$?
  mkdir -p out; cp "$d/out/stale.png" "out/update-$1.png" 2>/dev/null
  n=$(magick compare -metric AE "$d/out/stale.png" "$d/out/fresh.png" null: 2>&1 | cut -d' ' -f1)
  if [ $r = 0 ] && [ "$n" = 0 ] && ! grep -qE 'Cannot load|No such file' "$d/log"; then echo "ok   $1 -> $V: a running face survives the update"; else echo "FAIL $1 -> $V: exit $r, $n pixels differ"; grep -E 'FAIL|Cannot|rror' "$d/log" | head -5; return 1; fi
}
one 0.6.0 & a=$!; one 0.7.0 & b=$!; one 0.7.1 & c=$!; one 0.8.0 & d=$!; bad=0; wait $a || bad=1; wait $b || bad=1; wait $c || bad=1; wait $d || bad=1; exit $bad
