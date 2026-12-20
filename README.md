# fish_functions

Collection of useful fish functions

## [ks -   interactively choose a kitty session](https://github.com/x3nu/fish_functions/tree/main/ks)

Let's you choose a kitty session from existing `.conf` files in the `~/.config/kitty/sessions/` folder.

**Requires fzf installed on the system, and `allow_remote_control yes` in `kitty.conf`**

Example entry in `kitty.conf` to launch in an overlay:

`map ctrl+shift+s launch --type=overlay --hold --allow-remote-control fish -c "ks"`

<a href="https://raw.githubusercontent.com/x3nu/fish_functions/refs/heads/main/ks/screenshot.png">
  <img src="https://raw.githubusercontent.com/x3nu/fish_functions/refs/heads/main/ks/screenshot.png" width="300" alt="App screenshot">
</a>

## [take - creates a folder and immediately enters it](https://github.com/x3nu/fish_functions/tree/main/take)

Recreates the `take` command from Oh My Zsh

Runs `mkdir -p <folder>`, and `cd <folder>` afterwards

