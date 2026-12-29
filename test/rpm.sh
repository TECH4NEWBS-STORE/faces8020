#!/bin/sh
# Installs, updates and removes the built RPM in a clean container with a fake dconf, and checks
# what happens to the front screen setting.
cd "$(dirname "$0")/.."
podman run --rm -v "$PWD/dist":/d:z,ro localhost/faces8020-build sh -c '
R=$(ls /d/harbour-faces8020-*.rpm | tail -1); V=$(rpm -qp --qf "%{version}" $R)
# rootless containers have no uid 100000: a fake getent hands out a user with id 1000 for it
useradd -u 1000 defaultuser; printf "#!/bin/sh\n[ \"\$1 \$2\" = \"passwd 100000\" ] && echo defaultuser:x:100000:100000::/home/defaultuser:/bin/sh\n" > /usr/local/bin/getent; chmod 755 /usr/local/bin/getent
cp /usr/local/bin/getent /usr/bin/getent
 mkdir -p /tmp/db; chmod 777 /tmp/db
cat > /usr/bin/dconf <<"X"
#!/bin/sh
[ "$(id -u)" = 1000 ] || { echo "not the phone user" >&2; exit 1; }
f=/tmp/db/$(echo "$2" | tr / _)
case $1 in read) cat $f 2>/dev/null;; write) printf "%s\n" "$3" > $f;; reset) echo "$@" >> /tmp/db/resets; rm -f $f;; esac
X
chmod 755 /usr/bin/dconf
command -v su >/dev/null || { cat > /usr/bin/su <<"X"
#!/usr/bin/python3
# stand-in: su -s SHELL USER -c COMMAND
import os, pwd, sys
u = pwd.getpwnam(sys.argv[3])
os.setgroups([]); os.setgid(u.pw_gid); os.setuid(u.pw_uid)
os.execv(sys.argv[2], [sys.argv[2], "-c", sys.argv[5]])
X
chmod 755 /usr/bin/su; }
K=/tmp/db/_desktop_lipstick-jolla-home_aux_display_view
ck() { [ "$2" = "$3" ] && echo "ok   $1" || { echo "FAIL $1: got [$2] want [$3]"; touch /tmp/bad; }; }
STOCK="\"/usr/share/feature-commodore/auxdisplay/AuxDisplay.qml\""
echo "$STOCK" > $K; chmod 666 $K
rpm -i --nodeps $R; ck "installing leaves the original screen alone" "$(cat $K)" "$STOCK"
[ -f /usr/share/harbour-faces8020/face/$V/Face.qml ] && [ -f /usr/share/harbour-faces8020/qml/Version.js ] || touch /tmp/bad
echo "\"/usr/share/harbour-faces8020/face/0.0.1/Face.qml\"" > $K
rpm -U --force --nodeps $R; ck "updating moves to the new face" "$(cat $K)" "\"/usr/share/harbour-faces8020/face/$V/Face.qml\""
rpm -e harbour-faces8020; for P in 0.6.0 0.7.0 0.7.1 0.8.0; do [ -f /d/harbour-faces8020-$P-1.noarch.rpm ] || continue
  rpm -i --nodeps /d/harbour-faces8020-$P-1.noarch.rpm; (cd /usr/share/harbour-faces8020/face/$P && find . -type f | sort) > /tmp/files
  rpm -U --nodeps $R; ck "updating from $P succeeds" "$(rpm -q --qf "%{version}" harbour-faces8020)" "$V"
  ck "every file of $P can still be read" "$(cd /usr/share/harbour-faces8020/face/$P && while read f; do cat $f > /dev/null 2>&1 || echo $f; done < /tmp/files)" ""
  rpm -e harbour-faces8020; done
echo "\"/usr/share/harbour-faces8020/face/0.0.1/Face.qml\"" > $K; chmod 666 $K; rpm -i --nodeps $R; rpm -e harbour-faces8020; ck "removing resets the setting" "$(cat $K 2>/dev/null)" ""
ck "and our own settings" "$(tail -1 /tmp/db/resets)" "reset -f /apps/faces8020/"
rpm -i --nodeps $R; echo "\"/home/x/other.qml\"" > $K; rpm -e harbour-faces8020; ck "someone else s face survives removal" "$(cat $K)" "\"/home/x/other.qml\""
[ ! -e /usr/share/harbour-faces8020 ] || touch /tmp/bad
[ ! -e /tmp/bad ]'
