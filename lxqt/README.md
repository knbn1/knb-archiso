# KNBnoob1's custom Archiso profile (LXQt Variant)

<img width="1726" height="1080" alt="image" src="https://github.com/user-attachments/assets/052a77b9-55d4-4f62-a3ac-0dc56b8dc863" />

## Pre-installed applications

- Terminal: `qterminal` with `bash`
- Task Manager/Resource Monitor: `htop`
- Web browser: `firefox-esr`
- Text editors: `nano`, `mousepad`
- Image viewer: `lximage-qt`
- File manager: `thunar`
- Media player: `parole`
- Office suite: `libreoffice-fresh`
- Other apps: `fastfetch`, `wikiman`, `arch-wiki-docs`, `gparted`, `flatpak`

## Known bugs for LXQt

### Virtualbox does not make it to the desktop

This appears to be a video driver bug, according to the logs.

`[EGL] command: eglInitialize, error: EGL_NOT_INITIALIZED (0x3001), message: "DR12: failed to create screen"`

`[render/vulkan/vulkan.c:182] Could not create instance: ERROR_INCOMPATIBLE_DRIVER (-9)`

No fix currently exists for this issue. If you can, use [QEMU](https://www.qemu.org/) instead, or switch to the Plasma variant.

### ~~`labwc` kicking you back to `greetd`~~

~~Sometimes `labwc` will kill itself and kick you back to the login screen, requiring you to log in again. This only happens once per boot. Could be an issue with the autostart.~~ 

This no longer appears to be an issue. Presumably fixed in commit [f4d33abbfa7eccd293adb4b474cfe9875e9a3c0c](https://github.com/knbn1/knb-archiso/commit/f4d33abbfa7eccd293adb4b474cfe9875e9a3c0c)

### ~~Polkit non-functional~~

~~Not too sure, currently trying out some different auth agents.~~

Turns out this isn't an issue with Polkit, rather X11 apps in Wayland (as I was testing this with `gparted`) not setting some variables correctly. This is a very common thing to see actually! Something like:

`Gtk-WARNING **: cannot open display: :0`

Currently troubleshooting this issue.

### Something else?

If you are experiencing something weird, either troubleshoot it yourself and make a pull request with the fix or [Open an issue](https://github.com/knbn1/knb-archiso/issues).
