# KNBnoob1's custom Archiso profile (LXQt Variant)

## Pre-installed applications

- Terminal: `qterminal` with `bash`
- Task Manager/Resource Monitor: `htop`
- Web browser: `firefox-esr`
- Text editors: `nano`, `mousepad`
- File manager: `thunar`
- Media player: `parole`
- Office suite: `libreoffice-fresh`
- Other apps: `fastfetch`, `wikiman`, `arch-wiki-docs`, `gparted`, `flatpak`

## Known bugs

### `labwc` kicking you back to `greetd` (LXQt)

~~Sometimes `labwc` will kill itself and kick you back to the login screen, requiring you to log in again. This only happens once per boot. Could be an issue with the autostart.~~ 

This no longer appears to be an issue. Presumably fixed in commit [f4d33abbfa7eccd293adb4b474cfe9875e9a3c0c](https://github.com/knbn1/knb-archiso/commit/f4d33abbfa7eccd293adb4b474cfe9875e9a3c0c)

### Polkit non-functional (LXQt)

Not too sure, currently trying out some different auth agents.
