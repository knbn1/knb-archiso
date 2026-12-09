# KNBnoob1's custom Archiso profiles

My archiso profiles for LXQt and KDE Plasma.

Please see [the archiso wiki page](https://wiki.archlinux.org/title/Archiso) for more information on what `archiso` is and how to use it.

## Variants:

- LXQt: for low resource setups. Includes a `labwc` Wayland compositor running the LXQt desktop environment. Image size roughly 1.9GB, 4GB RAM recommended.
- KDE Plasma: higher-end setups can use this. Mostly default KDE Plasma components, with some features removed for the sake of portability. Image size roughly 2.4GB, 8GB RAM recommended.

## Pre-installed apps

Both come with the same basic set of applications, but depending on the DE, some may differ.
- Terminal: `qterminal` with `bash` in LXQt, `konsole` with customized `oh-my-zsh` in Plasma
- Task Manager/Resource Monitor: `htop` (both), `plasma-systemmonitor` (Plasma)
- Web browser: `firefox-esr`
- Text editors: `nano` (both), `mousepad` (LXQt), `kate` (Plasma)
- File managers: `thunar` (LXQt), `dolphin` (Plasma)
- Media player: `parole` (LXQt), `vlc` (Plasma)
- Office suite: `libreoffice-fresh`
- Other apps (both): `fastfetch`, `wikiman`, `arch-wiki-docs`, `gparted`, `flatpak` (though Plasma has the `discover` frontend)

## Building the ISO

Prerequisites:

- You will need approx. 6GB of free storage space to compile it yourself.
- You will need the [chaotic-aur](https://aur.chaotic.cx/) repo installed on the host before compiling.

Clone this repository to download the profile, either via `git clone` or clicking the green Code button at the top and selecting "Download ZIP".

Then `cd` into wherever you cloned the repository to.

Make sure you have `archiso` installed on your system and build it according to [the wiki instructions](https://wiki.archlinux.org/title/Archiso#Build_the_ISO).

To build LXQt, set the profile to `lxqt`, and `plasma` vice versa.

If you get a "disk quota exceeded" error, you should change the work directory to another place on your disk instead of using `/tmp` in RAM.

The resulting `.iso` image will be named `knb-archiso-[edition]-yyyy.mm.dd-x86_64.iso`, located in whatever you set the output directory as.

After compiling, you can flash it to an external drive with your tool of choice, `dd` works fine enough.

## Notes

- Tested both on QEMU and several laptops, but stability is not guaranteed for every device. You may need to do some manual configuration for things such as NVIDIA drivers.
- Cowspace (Copy-on-Write space, essentially the RAM disk) size differs between variants: LXQt uses 500MB, while Plasma uses 1GB.
- The default user (autologin) is `live` with no password.
- `greetd` (in conjunction with `greetd-tuigreet`) is used as the login manager.
- No installer application included, this is meant to be used purely as a live environment. You can however manually install by using `pacstrap` and copying over my configuration files from `/etc/skel`.
- This software is provided as is, if you want to make your own profile then feel free to use mine as a template. Of course it's recommended you follow the [actual guide on the ArchWiki](https://wiki.archlinux.org/title/Archiso).

## Known bugs

### Virtualbox does not make it to the desktop

This appears to be a video driver bug, according to the logs.

`[EGL] command: eglInitialize, error: EGL_NOT_INITIALIZED (0x3001), message: "DR12: failed to create screen"`

`[render/vulkan/vulkan.c:182] Could not create instance: ERROR_INCOMPATIBLE_DRIVER (-9)`

### `labwc` kicking you back to `greetd` (LXQt)

~~Sometimes `labwc` will kill itself and kick you back to the login screen, requiring you to log in again. This only happens once per boot. Could be an issue with the autostart.~~ 

This no longer appears to be an issue. Presumably fixed in commit [f4d33abbfa7eccd293adb4b474cfe9875e9a3c0c](https://github.com/knbn1/knb-archiso/commit/f4d33abbfa7eccd293adb4b474cfe9875e9a3c0c)

### Polkit non-functional (LXQt)

Not too sure, currently trying out some different auth agents.

### Audio non-functional/shows "Dummy output"

~~Audio does not work yet. Again, I don't really know why. Troubleshooting according to the Archwiki.~~ 

[Paws fixed it!](https://github.com/knbn1/knb-archiso/commit/c5eb672de15de52cb657a900bdff41c03e8e88e5) Turns out it was some corruption happening to the audio drivers during the EROFS compression stage of `mkarchiso`. Switching to `squashfs` prevents this from happening.

If you still get "Dummy output", it is most likely a hardware problem that this project has no control over.
