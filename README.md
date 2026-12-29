# Mac Dotfiles

Pretty self-explanatory: here you can find the configuration files for my current M4 MacBook Air setup.

![Desktop with SketchyBar on top and kitty running fastfetch](assets/screenshot.png)

## What I use

| Tool | What for | Config |
|---|---|---|
| [yabai](https://github.com/koekeishiya/yabai) | Tiling window manager | `yabai/` |
| [skhd](https://github.com/koekeishiya/skhd) | Keymaps | `skhd/` |
| [SketchyBar](https://github.com/FelixKratz/SketchyBar) | Status bar | `sketchybar/` |
| [kitty](https://sw.kovidgoyal.net/kitty/) | Terminal | `kitty/` |
| [Starship](https://starship.rs) | zsh prompt | `starship.toml` |
| [Zed](https://zed.dev) | IDE | `zed/` |
| [Neovim](https://neovim.io) | Quick text editing, minimal config | `nvim/` |
| [fastfetch](https://github.com/fastfetch-cli/fastfetch) | System info, with a cicada | `fastfetch/` |
| [Zen](https://zen-browser.app) | Browser | – |
| [Raycast](https://www.raycast.com) | Spotlight alternative | – |
| [sioyek](https://sioyek.info) | PDF viewer | – |

kitty, Starship, SketchyBar and Neovim all use [Catppuccin](https://catppuccin.com) Mocha.

## Main shortcuts

| Keys | Action |
|---|---|
| `alt + return` | Open kitty |
| `alt + w` / `c` / `d` / `s` | Open Zen / Zed / Raycast / sioyek |
| `alt + h/j/k/l` | Focus the window to the left / down / up / right |
| `alt + shift + h/j/k/l` | Move the window |
| `cmd + 1-8` | Go to a space |
| `alt + shift + 1-8` | Send the window to a space and follow it |
| `alt + f` | Toggle fullscreen |
| `alt + shift + space` | Toggle floating |
| `alt + r` | Resize mode |
| `alt + q` | Close the window |

The rest are in [`skhd/skhdrc`](skhd/skhdrc).

## Setup

1. Install the tools above, plus a [Nerd Font](https://www.nerdfonts.com) for the icons. I use JetBrainsMono.
2. Copy the folders and `starship.toml` into `~/.config`.
3. For Neovim, install [vim-plug](https://github.com/junegunn/vim-plug) and run `:PlugInstall`.
4. Give yabai and skhd Accessibility permission in System Settings > Privacy & Security.
