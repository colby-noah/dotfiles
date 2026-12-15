# dotfiles

My Arch Linux setup: i3 on X11, kitty, zsh and Neovim. The configs are managed with [GNU Stow](https://www.gnu.org/software/stow/) so a fresh machine can be set up in a few commands.

## What's in here

| Folder     | Links to                   | What it is                        |
|------------|----------------------------|-----------------------------------|
| `i3`       | `~/.config/i3`             | Tiling window manager             |
| `i3status` | `~/.config/i3status`       | Status bar contents               |
| `kitty`    | `~/.config/kitty`          | Terminal emulator                 |
| `nvim`     | `~/.config/nvim`           | Neovim editor                     |
| `zsh`      | `~/.zshrc`, `~/.zprofile`  | Shell config (oh-my-zsh)          |
| `gtk-3.0`  | `~/.config/gtk-3.0`        | GTK app theme settings            |
| `nitrogen` | `~/.config/nitrogen`       | Wallpaper settings                |
| `x11`      | `~/.xinitrc`               | Starts i3 when running `startx`   |

`pkglist-native.txt` lists packages from the official repos and `pkglist-aur.txt` lists packages from the AUR.

## How it works

Each top-level folder is a Stow "package" that copies the layout of your home directory. Running `stow i3` from inside this repo creates the symlink `~/.config/i3 -> ~/dotfiles/i3/.config/i3`, so the real files live here under version control and programs still find them in the usual place.

## Setting up a new machine

Starting from a base Arch install with `git`, `base-devel` and an AUR helper ([yay](https://github.com/Jguer/yay)):

```bash
git clone https://github.com/colby-noah/dotfiles ~/dotfiles
cd ~/dotfiles

# install packages
sudo pacman -S --needed - < pkglist-native.txt
yay -S --needed - < pkglist-aur.txt

# link configs into place
stow */
```

If Stow reports a conflict, a real file already exists where it wants to put a link. Move or delete that file (for example, the default `~/.zshrc` from a new install) and run `stow` again.

## Updating

```bash
cd ~/dotfiles
pacman -Qqen > pkglist-native.txt   # refresh package lists
pacman -Qqem > pkglist-aur.txt
git add . && git commit -m "describe the change" && git push
```

## License

[MIT](LICENSE). Borrow whatever's useful.
