# MyArch Linux

**MyArch** — Arch Linux (`releng` archiso) asosida yaratilgan, **Cinnamon** ish stoli, **LightDM (`lightdm-slick-greeter`)**, **GRUB (UEFI)**, **Plymouth** va **Calamares** o‘rnatuvchisiga ega shaxsiy Linux distributivi.

---

## Asosiy xususiyatlar

- **Yadro va drayverlar**: `linux-lts` + `linux-lts-headers`, `intel-ucode`, `amd-ucode`, Intel GPU (`mesa`, `vulkan-intel`, `intel-media-driver`, `libva-intel-driver`), AMD/NVIDIA ochiq drayverlari, Wi-Fi/tarmoq firmware (`linux-firmware`, `NetworkManager`), VirtualBox (`virtualbox-guest-utils`, `virtualbox-guest-iso`).
- **Grafik muhit va UI**:
  - **Cinnamon** + **LightDM** (`lightdm-slick-greeter`)
  - Mavzular: **MacTahoe-Dark** (default), **MacTahoe-Light**, **Flat-Remix-GTK-Blue-Dark**
  - Ikonka va kursor: **Qogir-Dark**
  - Shriftlar: **Space Grotesk** (UI), **Hack Nerd Font** (terminal/monospace), `noto-fonts`, `noto-fonts-cjk`, `noto-fonts-emoji`
  - **Taskbar**: `Cinnamenu@json` (maxsus MyArch logotipi bilan), `grouped-window-list` (Home/Nautilus, Terminal, Antigravity, VS Code, Telegram, Google Chrome, System Manager), `weather@mockturtl` (default Toshkent), 24 soatlik soat (`%H:%M`).
- **O‘rnatuvchi (`Calamares`)**:
  - **Online / Offline** rejim tanlash oynasi (internet bo‘lmasa offline davom etish yoki yopish imkoniyati).
  - Online rejimda `reflector` orqali **Uzbekistan, Kazakhstan, Austria, Germany** mirrorlari yangilanib, rasmiy paketlar mirrordan yangilanadi.
  - O‘rnatish jarayonida MyArch slayd-shou (`show.qml`, `slide1.jpg`–`slide3.jpg`).
  - O‘rnatish yakunida **Restart now** yoki Live tizimda testni davom ettirish tanlovi.
- **Ko‘p tillilik va fon rasmlari**:
  - Live tizim ochilganda til tanlash oynasi chiqadi:
    - **O‘zbekcha (`uz_UZ.UTF-8`)** — yangilangan alifbo (`Ö Ğ Ş Ç`, `AltGr + O/G/S/C`) + `uzbekistan.jpeg`
    - **Qozoqcha (`kk_KZ.UTF-8`)** — `kazakhstan.jpeg`
    - **Qirg‘izcha (`ky_KG`)** — `kyrgyzstan.jpeg`
    - **Inglizcha (`en_US.UTF-8`)** — `turkistan.jpeg`
    - **Ruscha (`ru_RU.UTF-8`)** — `turkistan.jpeg`
  - `Home` ichidagi standart papkalar (`Desktop`, `Documents`, `Downloads`, `Music`, `Pictures`, `Public`, `Templates`, `Videos`) barcha tillarda inglizcha saqlanadi.
- **Live foydalanuvchi**: `liveuser` (parolsiz kirish va `sudo` huquqi).

---

## O‘rnatilgan dasturlar va vositalar

- **Brauzer va aloqa**: `google-chrome`, `telegram-desktop-bin`, `yandex-music-bin`
- **Dasturlash va AI**: `visual-studio-code-bin`, `antigravity-ide`, `chatgpt-desktop`, `claude-desktop`, `openai-codex`, `jdk21-openjdk`, `git`, `base-devel`
- **Konteynerlar**: `docker`, `docker-compose`, `docker-buildx`, `containerd`
- **Terminal va muharrir**: `gnome-terminal` (`Alt + T`, `100x25`, `Hack Nerd Font 16`, I-Beam kursor), `zsh` (`grml-zsh-config`, `zsh-autosuggestions`, `zsh-syntax-highlighting`), `micro` (`EDITOR=micro`), `fastfetch` (MyArch ASCII logotipi bilan)
- **Fayl, arxiv va multimedia**: `nautilus`, `file-roller`, `7zip`, `zip`, `unzip`, `unrar`, `ntfs-3g`, `exfatprogs`, `gnome-online-accounts`, `gvfs-goa` (Google Drive), `gvfs-onedrive`, `gvfs-smb`, `vlc` (`vlc-plugin-ffmpeg`, `vlc-plugin-x264`), `flameshot` (`Print` → `flameshot gui`), `copyq`, `system_manager`, `paru-bin`

---

## ISO yig‘ish (Build) tartibi

### 1. AUR paketlarni yig‘ish
Lokal `custom-repo/` omboriga AUR paketlarni yig‘ish uchun (oddiy foydalanuvchi sifatida, `sudo` siz):
```bash
./build-aur-pkgs.sh
```

### 2. ISO faylni yaratish
```bash
sudo rm -rf /var/tmp/archiso-tmp
sudo mkarchiso -v -w /var/tmp/archiso-tmp -o ../out .
```
Tayyor ISO fayl `../out/myarch-YYYY.MM.DD-x86_64.iso` manzilida yaratiladi.

---

## Loyiha tuzilmasi

- `profiledef.sh` — ISO nomi (`myarch`), label, `uefi.grub` / `bios.syslinux`, `zstd` siqish va fayl ruxsatlari.
- `packages.x86_64` — Tizimga kiritiladigan rasmiy va custom/AUR paketlar ro‘yxati.
- `pacman.conf` — `pacman` va lokal `[custom]` ombori sozlamalari.
- `build-aur-pkgs.sh` — AUR paketlarni yig‘ib `custom-repo/` ga qo‘shuvchi skript.
- `grub/` — Minimalistik dark GRUB mavzusi va yuklash konfiguratsiyalari.
- `syslinux/` & `efiboot/` — BIOS va UEFI yuklovchi sozlamalari.
- `airootfs/` — Live va o‘rnatilgan tizim fayllari (`calamares`, `lightdm`, `cinnamon`, `fastfetch`, `zsh`, shriftlar, mavzular, fon rasmlari va skriptlar).
