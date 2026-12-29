<p align="center"><img src="logo-preview.png" width="128" alt="Faces8020 logo"></p>

<h1 align="center">Faces8020</h1>

Clock faces for the front screen of the Commodore Callback 8020 (Sailfish OS). Sixty ready-made faces, and
settings for everything on them. On the phone the app is called **Faces**; the package is `harbour-faces8020`.
Tested on a real Callback 8020 (version 0.6.0).

![The faces](screenshots/faces.png)

<p><img src="screenshots/home.png" width="240"> <img src="screenshots/customize.png" width="240"></p>

## Install
From the **App Store** ([Store8020](https://github.com/TECH4NEWBS-STORE/store8020)), or download the RPM from the
[latest release](https://github.com/TECH4NEWBS-STORE/faces8020/releases/latest) and open it on the phone (Settings → Untrusted software allowed).

## What you can change
56 layouts, 12 fonts, clock size, text, second and background color, 9 backdrops, 12/24-hour time, leading zero,
date format, battery style, signal bars, notification counts and the song that is playing. Changing a built-in face
makes your own copy of it. A ringing call always takes over the screen with the caller's name and number.

## Keys
Left/Right browse · * and # jump five · OK put it on the front screen · 0 or Options customize · 5 preview with music, then with a call ·
Back closes. While customizing: Up/Down pick a setting, Left/Right change it. Changes are saved as you go.

## How it works
The front screen is a 128×160, 16-bit color display. Sailfish's home screen draws it from the QML file named by the
dconf key `/desktop/lipstick-jolla-home/aux_display_view`; this app points that key at its own file and keeps the
chosen face under `/apps/faces8020/`. Nothing in the system is modified, there is no background service, and developer
mode isn't needed. Choose **Original**, or remove the package, to get Commodore's screen back.

This relies on how Sailfish OS 5.3 works today; an OS update could change it.

## Build / test
- `./build.sh` → `dist/harbour-faces8020-<version>-1.noarch.rpm` (podman)
- `test/run.sh`: the app and every face, headless in Qt 5.6 with stand-ins for the phone's modules; pictures in `test/out`
  (`test/run.sh cab` runs only the parts whose name starts with `cab`)
- `test/rpm.sh`: install, update and remove the RPM with a fake dconf
- `test/update.sh`: replaces the package under a face that is still running. After each release, add its version to the list in
  the spec so its folder keeps working
- New face: an entry in `PRESETS` in `face/Themes.js`. New layout: a file in `face/layouts/` and a line in `LAYOUTS`.

## Credits
How the front screen is driven was first worked out by Binny Zupnick in
[sailfish-outerdisplay](https://github.com/bzupnick/sailfish-outerdisplay) (MIT). Fonts are under the SIL Open Font
License, see `face/fonts/licenses/`. The code is MIT. All artwork is drawn from scratch in QML; the world map is made from Natural Earth (public domain).
Not made or endorsed by Commodore, Jolla, Microsoft, Sony, Nintendo, the OpenBSD project or Warner Bros.
