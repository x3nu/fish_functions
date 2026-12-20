## Interactively choose and launch a Kitty session

Let's you choose a kitty session from existing `.conf` files in the `~/.config/kitty/sessions/` folder.

**Requires fzf installed on the system, and `allow_remote_control yes` in `kitty.conf`**

Example entry in `kitty.conf` to launch in an overlay:

`map ctrl+shift+s launch --type=overlay --hold --allow-remote-control fish -c "ks"`

![Screenshot](https://raw.githubusercontent.com/x3nu/fish_functions/refs/heads/main/ks/screenshot.png)
