# KNBnoob1's custom Archiso profile

An Archiso profile.

Please see [the archiso wiki page](https://wiki.archlinux.org/title/Archiso) for more information on what `archiso` is and how to use it.

## Features:
- Minimalistn't Wayland `labwc` compositor, running a customized `lxqt` session + `swaylock-effects`
- `qterminal` as the terminal app
- NetworkManager and Pipewire for networking and audio
- Bundled applications: `nano`, `htop`, `fastfetch`, `parole`, `mousepad`, `libreoffice-fresh`, `gparted`, `thunar`, `wikiman`, `arch-wiki-docs`, `firefox-esr`. If you wish, you can remove `libreoffice-fresh`, `wikiman`, `arch-wiki-docs` and `firefox-esr` from `packages.x86_64` for a slimmer system.
- Packages from the AUR can be installed via `paru`, alternatively [chaotic-aur](https://aur.chaotic.cx/) is also included as a custom repository for some pre-built AUR packages.
- Flatpak pre-installed

Please refer to [`packages.x86_64`](https://github.com/knbn1/knb-archiso/blob/main/packages.x86_64) for the full package list.

## Installation:

Notes:
- You will need approx. 6GB of free storage space to compile it yourself.
- You will need the [chaotic-aur](https://aur.chaotic.cx/) repo installed on the host before compiling.

Clone this repository to download the profile, either via `git clone` or clicking the green Code button at the top and selecting "Download ZIP". DO NOT `cd` into it yet!

Make sure you have `archiso` installed on your system and build it according to [the wiki instructions](https://wiki.archlinux.org/title/Archiso#Build_the_ISO).

Assuming we're working in `~/archiso-work` and outputting to `~/archiso-out`:

`mkarchiso -v -r -w ~/archiso-work -o ~/archiso-out knb-archiso`

If you get a "disk quota exceeded" error, you should change the work directory to another place instead of `/tmp`.

The resulting `.iso` image will be named `knb-archiso-yyyy.mm.dd-x86_64.iso`, located in whatever you set the output directory as.

After compiling, you can flash it to an external drive with your tool of choice, `dd` works fine enough.

## Notes:
- Compiled `.iso` image size is roughly 2GB. 
- 4GB of RAM is recommended for most use cases. Around 2.3GB of that goes to initializing the root filesystem and `cowspace` in RAM.
- Tested both on QEMU and several laptops, but stability is not guaranteed for every device. You may need to do some manual configuration for things such as NVIDIA drivers.
- The default user (autologin) is `live` with no password.
- `greetd` (in conjunction with `greetd-tuigreet`) is used as the login manager.
- No installer application included, this is meant to be used purely as a live environment. You can however manually install by using `pacstrap` and copying over my configuration files from `/home/live/.config`.
- This software is provided as is, if you want to make your own profile then feel free to use mine as a template. Of course it's recommended you follow the [actual guide on the ArchWiki](https://wiki.archlinux.org/title/Archiso).

## Known bugs

### Virtualbox does not make it to the desktop

This appears to be a video driver bug, according to the logs.

`[EGL] command: eglInitialize, error: EGL_NOT_INITIALIZED (0x3001), message: "DR12: failed to create screen"`

`[render/vulkan/vulkan.c:182] Could not create instance: ERROR_INCOMPATIBLE_DRIVER (-9)`

### `labwc` kicking you back to `greetd`

~~Sometimes `labwc` will kill itself and kick you back to the login screen, requiring you to log in again. This only happens once per boot. Could be an issue with the autostart.~~ 

This no longer appears to be an issue. Presumably fixed in commit [f4d33abbfa7eccd293adb4b474cfe9875e9a3c0c](https://github.com/knbn1/knb-archiso/commit/f4d33abbfa7eccd293adb4b474cfe9875e9a3c0c)

### Polkit non-functional

Not too sure, currently trying out some different auth agents.

### Audio non-functional/shows "Dummy output"

~~Audio does not work yet. Again, I don't really know why. Troubleshooting according to the Archwiki.~~ 

[Paws fixed it!](https://github.com/knbn1/knb-archiso/commit/c5eb672de15de52cb657a900bdff41c03e8e88e5) Turns out it was some corruption happening to the audio drivers during the EROFS compression stage of `mkarchiso`.

If you still get "Dummy output", it is most likely a hardware problem that this project has no control over.
