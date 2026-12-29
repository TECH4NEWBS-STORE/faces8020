#!/bin/sh
# Headless tests in Qt 5.6 (what Sailfish has), a dozen containers side by side. Pictures land in test/out.
cd "$(dirname "$0")"
rm -rf app out; mkdir -p app/face out
cp -r ../qml app/qml; cp -r ../face app/face/test; cp ../face/Themes.js app/qml/
printf '.pragma library\nvar VERSION = "test"\n' > app/qml/Version.js
find app/qml -name '*.qml' | xargs sed -i -e 's/PageStatus\.Active/2/g' -e 's/Orientation\.Portrait/1/g' \
  -e 's/TruncationMode\.Fade/1/g' -e 's/FadeAnimation {}/NumberAnimation { duration: 150 }/g'
# the stubs have no enums
sed -i 's/WallClock\.Minute/1/' app/face/test/sources/Clock.qml
sed -i 's/BatteryStatus\.Connected/1/' app/face/test/sources/Battery.qml
sed -i 's/DBus\.SessionBus/0/' app/face/test/sources/Media.qml
ONLY=$1      # test/run.sh cab: only the parts whose name starts with "cab"
part() {
  case $1 in "$ONLY"*) ;; *) return 0 ;; esac
  podman run --rm -v "$PWD":/t:z -v "$PWD/out":/out:z -w /t -e LANG=C.UTF-8 localhost/pod8020-qt56 sh -c "dbus-uuidgen > /etc/machine-id; \
    timeout 60 xvfb-run -a -w 1 -s '-screen 0 1280x2700x24 +extension GLX +render' stdbuf -oL -eL /usr/lib64/qt5/bin/qmltestrunner -import /t/stubs -input $2.qml $3" > out/$1.txt 2>&1
}
part flow flow & a=$!
part faces gallery "gallery::test_presets" & b=$!
part fontsa gallery "gallery::test_fontsa" & c=$!
part fontsb gallery "gallery::test_fontsb" & e=$!
part fontsc gallery "gallery::test_fontsc" & g=$!
part nerd gallery "gallery::test_sky gallery::test_island gallery::test_codes gallery::test_planets gallery::test_blocks gallery::test_punch gallery::test_dungeon gallery::test_scopelive" & h=$!
part cabinet gallery "gallery::test_cabinet" & j=$!
part cabhedge gallery "gallery::test_hedge" & k=$!
part cabducks gallery "gallery::test_ducks" & l=$!
part cabrest gallery "gallery::test_mole gallery::test_roadtrip gallery::test_jellies" & m=$!
part logic gallery "gallery::test_live gallery::test_words gallery::test_choices gallery::test_ink gallery::test_nerd gallery::test_sysinfo" & d=$!
part motion gallery "gallery::test_motion" & f=$!
bad=0; for p in $a $b $c $d $e $f $g $h $j $k $l $m; do wait $p || bad=1; done
grep -hE '^(PASS|FAIL|Totals|QWARN|QFATAL)|Loc:|Actual|Expected|rror' out/*.txt | sort | uniq -c | sort -rn | head -60
exit $bad
