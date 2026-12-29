Name:       harbour-faces8020
Summary:    Clock faces for the front screen of the Commodore Callback 8020
Version:    0.9.0
Release:    1
License:    MIT and OFL-1.1
BuildArch:  noarch
URL:        https://github.com/TECH4NEWBS-STORE/faces8020
Source0:    %{name}-%{version}.tar.gz
Requires:   sailfishsilica-qt5 >= 0.10.9
Requires:   libsailfishapp-launcher
Requires:   nemo-qml-plugin-configuration-qt5
Requires:   dconf

# Keep the package readable by Sailfish's older rpm.
%define _binary_payload w9.gzdio
%define _source_payload w9.gzdio
%define _build_id_links none
%global debug_package %{nil}
%global __brp_mangle_shebangs %{nil}
%global __python %{nil}
%global __os_install_post %{nil}

%description
Faces8020 ("Faces" on the phone) changes the front screen of the Commodore
Callback 8020: sixty ready-made faces, and settings for the layout, font,
colors, time and date format, battery and more. Nothing in the system is
modified; removing the package brings the original screen back.

%prep
%setup -q

%build

%install
mkdir -p %{buildroot}%{_datadir}/%{name}/face
cp -r qml %{buildroot}%{_datadir}/%{name}/
# Lipstick caches QML by path, so each version of the face gets its own folder.
cp -r face %{buildroot}%{_datadir}/%{name}/face/%{version}
# The home screen or an open Faces app may go on running from an earlier version's folder after an
# update. Those paths must keep working, or every face loses its fonts and layouts: add each
# published version to this list, for good. Files are linked one by one, because rpm cannot replace
# a folder by a link.
for old in 0.6.0 0.7.0 0.7.1 0.8.0; do
  (cd face && find . -type f) | sed 's|^\./||' | while read -r f; do
    up=$(dirname "$f" | sed -e 's|^\.$||' -e 's|[^/][^/]*|..|g')
    mkdir -p "%{buildroot}%{_datadir}/%{name}/face/$old/$(dirname "$f")"
    ln -s "${up:+$up/}../%{version}/$f" "%{buildroot}%{_datadir}/%{name}/face/$old/$f"
  done
done
install -D -m 644 %{name}.desktop %{buildroot}%{_datadir}/applications/%{name}.desktop
for s in 86 108 128 172 256; do
  install -D -m 644 icons/$s.png %{buildroot}%{_datadir}/icons/hicolor/${s}x${s}/apps/%{name}.png
done

# Runs as root; the setting belongs to the phone's user (id 100000).
%post
u=$(getent passwd 100000 | cut -d: -f1)
[ -n "$u" ] && su -s /bin/sh "$u" -c '
  export DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/100000/dbus/user_bus_socket
  k=/desktop/lipstick-jolla-home/aux_display_view
  case "$(dconf read $k 2>/dev/null)" in *"/usr/share/harbour-faces8020/"*)
    dconf write $k "\"/usr/share/harbour-faces8020/face/%{version}/Face.qml\"" ;;
  esac' || :

# Removing the package (not updating it) gives the original screen back.
%preun
if [ "$1" -eq 0 ]; then
  u=$(getent passwd 100000 | cut -d: -f1)
  [ -n "$u" ] && su -s /bin/sh "$u" -c '
    export DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/100000/dbus/user_bus_socket
    k=/desktop/lipstick-jolla-home/aux_display_view
    case "$(dconf read $k 2>/dev/null)" in *"/usr/share/harbour-faces8020/"*) dconf reset $k ;; esac
    dconf reset -f /apps/faces8020/' || :
fi

%files
%defattr(-,root,root,-)
%{_datadir}/%{name}
%{_datadir}/applications/%{name}.desktop
%{_datadir}/icons/hicolor/*/apps/%{name}.png

%changelog
* Tue Dec 29 2026 Faces8020 - 0.9.0-1
- Five faces that play their own little arcade game: Hedge Maze, Mole Hill, Road Trip, Duck Crossing and Jelly Nebula

* Tue Dec 29 2026 Faces8020 - 0.8.0-1
- New faces: Marooned (a castaway on a desert island), Aquarium, Departures, Sonar and Editor

* Tue Dec 29 2026 Faces8020 - 0.7.1-1
- Fixes blank faces and wrong letters after an update while Faces or the front screen was still running the old version
- Faces notices when it has been updated and closes, ready to be opened again

* Tue Dec 29 2026 Faces8020 - 0.7.0-1
- Fifty faces: Resistor, Mixtape, Teletext, Orrery, Calendar, Morse, Blocks and Lander are new

* Tue Dec 29 2026 Faces8020 - 0.6.0-1
- New faces: Dungeon, Daylight (day and night map, world clocks), Defrag (your day as a disk), Scope (live processor and memory) and Punch Card

* Tue Dec 29 2026 Faces8020 - 0.5.0-1
- New faces: Penguin Fetch (live system stats), Blinkenlights, Moonlight (moon phase), Game of Life and Epoch

* Tue Dec 29 2026 Faces8020 - 0.4.0-1
- New faces: Xbox, Xbox 360, PlayStation 3, Nintendo Wii, PSP, Pong, Snake, Click Wheel, Amp and Swirl
- * and # jump five faces back and forward

* Tue Dec 29 2026 Faces8020 - 0.3.0-1
- New faces: Arcade, Nixie, Guru Meditation, Starship and 1984

* Mon Dec 28 2026 Faces8020 - 0.2.0-1
- New faces: Matrix, OpenBSD, Windows XP, Windows 98 and Orbit
- The face's name no longer runs into the key hints on the phone

* Mon Dec 28 2026 Faces8020 - 0.1.0-1
- First test build: twelve faces and a customise screen
