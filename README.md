# Dylen's Dotfiles

These are my dots. I run all of my workstations on an Arch Linux installation with Hyprland window management. You can pick and choose from my dots, but differing in these base layers will drastically reduce adaptability.

## Disclaimer

These dotfiles have been specifically curated for systems of my configuration. Any dependencies or other "required" software are only all necessary if you want to essentially duplicate my working environment.

## Install

### Initial Setup

If you plan to use these dotfiles on a new install, be sure to follow the [Arch Install Guide](https://wiki.archlinux.org/title/Installation_guide) before moving on. I have a personalized version for my LVM on LUKS setup in `BASE_INSTALL.md`.

#### Dependency Installation

Package lists, services and a bootstrap script live in my private `infra` repo, under `install/`: `bootstrap.sh` installs paru, every package,
these dotfiles (with `stow`), and enables services. For someone else using these dots: install
[`paru`](https://github.com/Morganamilo/paru), then whatever the configs below need.

#### Third Party Dependencies

- [Zellij](https://zellij.dev/documentation/installation.html) (terminal multiplexer) => `cargo install zellij --locked`
  (0.45 or newer, for the bundled [zjstatus](https://github.com/dj95/zjstatus) bar)
- [Bun](https://bun.com/docs/installation) (bundler) => `curl -fsSL https://bun.com/install | bash`

---

### Quality of Life Improvements

#### Keyboard Remapping

For sanity, I start with my keyboard modifiers before moving on. The packages `interception-tools` and `interception-vimproved-git` should have been installed from the previous command. If they are not already, make sure they are before proceeding.

First, Modify the `PKGBUILD` as instructed in [the spec](https://aur.archlinux.org/packages/interception-vimproved-git) (can be found at `~/.cache/paru/clone/interception-vimproved-git/PKGBUILD`). Next, create a `udevmon` spec at `/etc/interception/udevmon.d/udevmon.yaml` similar to what's below:

```yaml
- JOB: "intercept -g $DEVNODE | interception-vimproved | uinput -d $DEVNODE"
  DEVICE:
    NAME: ".*((k|K)(eyboard|EYBOARD)).*"
```

Enable and start the service. Test to make sure it works.

```bash
sudo systemctl enable udevmon --now
systemctl status udevmon
```

### Activating Dots

Make sure you do not have conflicting dotfiles. `stow` will throw errors if you have your own config that differs. Additionally, naive usage of certain `stow` flags may be destructive if used without care.

> [!IMPORTANT]
> Make sure you want to use all utilities in my dotfiles. If not, manage `dotfiles/*` accordingly.

```bash
sudo pacman -S stow  # For symlink creation and dotfile maintenance over time
cd ~
git clone git@github.com:gradyl16/dotfiles
cd dotfiles
stow .
start-hyprland       # Temporary until autostart is configured (refer to Arch Wiki: agetty)
```

Make sure to edit `/etc/pacman.conf` with the options "Color" and "ILoveCandy"

## Special Notes

### Machines

| Branch | Machine | Desktop |
|---|---|---|
| `main` | shibuya (three monitors) | Hyprland |
| `main` | beijing (server) | i3: `i3`, `i3status-rust`, `picom`, `rofi`, `dunst`, `xsettingsd` and `.Xresources` are only for it |
| `laptop` | tokyo | Hyprland |

`laptop` is `main` plus tokyo's own monitors, lock screen, bar, font size, idle and zellij settings.
tokyo merges `main` into it by itself every hour (`dotfiles-pull`, only on that branch) and sends a
notification if it can't. tokyo's Neovim config follows `main` of its own repo.

### Zellij

New sessions use the `soft` layout. Opening a terminal while no `Environment` session is running
creates one from `layouts/environment.kdl`, with its programs already started.

### Wayle

Settings changed in wayle's UI go to `~/.config/wayle/runtime.toml`, which `stow` leaves alone. To save them:
`cp ~/.config/wayle/runtime.toml ~/dotfiles/.config/wayle/`

### Neovim

This config has an entire repository to itself. If you don't recursively clone subprojects, you won't have my neovim config.

### Kitty

`s` as an alias for `kitten ssh` will only work if you are not inside of a `zellij` session. For some reason, the keypass protocol built into kitty doesn't work inside of `zellij`. If you are regularly connecting to remotes from inside of `zellij`, use the default `ssh` client.

## References

### Themes

- [Catppuccin](https://catppuccin.com) Frappé everywhere, with Mocha's softer accents. The theme files are the official ports
  with their 14 accent colors swapped by `pastel.sh`. To update one, download the official file over it and run
  `./pastel.sh` again. GTK, cursors and folder icons come from packages and keep Frappé's own accents

## Misc

- Add note about enabling color and insults in `pacman.conf`
