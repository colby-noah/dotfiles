# dotfiles

My Arch Linux setup: i3 on X11 with a Tokyo Night theme, kitty, zsh and Neovim. The configs are managed with [GNU Stow](https://www.gnu.org/software/stow/) so a fresh machine can be set up in a few commands.

![screenshot](screenshot.png)

## The setup

- **Window manager:** i3 with gaps, thin borders and Tokyo Night colors
- **Compositor:** picom for rounded corners, shadows, fading and transparency
- **Terminal:** kitty, slightly transparent
- **Font:** IBM Plex Mono ([BlexMono Nerd Font](https://www.nerdfonts.com/))
- **Shell:** zsh with oh-my-zsh and powerlevel10k
- **Editor:** Neovim with [tokyonight.nvim](https://github.com/folke/tokyonight.nvim)
- **Lock screen:** i3lock-color with a Tokyo Night ring, triggered by xss-lock on suspend, after 10 minutes idle, or with `Super+Escape`

## What's in here

| Folder     | Links to                  | What it is                                                                                              |
| ---------- | ------------------------- | ------------------------------------------------------------------------------------------------------- |
| `i3`       | `~/.config/i3`            | Window manager config; colors and gaps in `theme.conf`                                                  |
| `i3status` | `~/.config/i3status`      | Status bar contents                                                                                     |
| `picom`    | `~/.config/picom`         | Compositor effects                                                                                      |
| `kitty`    | `~/.config/kitty`         | Terminal emulator                                                                                       |
| `nvim`     | `~/.config/nvim`          | Neovim config ([separate repo](https://github.com/colby-noah/nvim-config), included as a git submodule) |
| `zsh`      | `~/.zshrc`, `~/.zprofile` | Shell config                                                                                            |
| `scripts`  | `~/.local/bin`            | Lock screen and helper scripts                                                                          |
| `gtk-3.0`  | `~/.config/gtk-3.0`       | GTK app theme settings                                                                                  |
| `nitrogen` | `~/.config/nitrogen`      | Wallpaper settings (optional, currently unused)                                                         |
| `x11`      | `~/.xinitrc`              | Sets the background, starts picom, then i3 on `startx`                                                  |

`pkglist-native.txt` lists packages from the official repos and `pkglist-aur.txt` lists packages from the AUR.

## How it works

Each top-level folder is a Stow "package" that copies the layout of your home directory. Running `stow i3` from inside this repo creates the symlink `~/.config/i3 -> ~/dotfiles/i3/.config/i3`, so the real files live here under version control and programs still find them in the usual place.

## Setting up a new machine

Starting from a base Arch install with `git`, `base-devel` and an AUR helper ([yay](https://github.com/Jguer/yay)):

```bash
git clone --recurse-submodules https://github.com/colby-noah/dotfiles ~/dotfiles
cd ~/dotfiles

# install packages
sudo pacman -S --needed - < pkglist-native.txt
yay -S --needed - < pkglist-aur.txt

# link configs into place
stow */
```

`--recurse-submodules` also downloads the Neovim config. If you cloned without it, run `git submodule update --init`.

If Stow reports a conflict, a real file already exists where it wants to put a link. Move or delete that file (for example, the default `~/.zshrc` from a new install) and run `stow` again.

## Updating

```bash
cd ~/dotfiles
pacman -Qqen > pkglist-native.txt   # refresh package lists
pacman -Qqem > pkglist-aur.txt
git add . && git commit -m "describe the change" && git push
```

Neovim changes are committed in `~/.config/nvim` first, then recorded here with `git add nvim/.config/nvim && git commit -m "Bump nvim"`.

## License

[MIT](LICENSE). Borrow whatever's useful.
