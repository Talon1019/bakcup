# Reload your dotfiles on a fresh install

Your configs are backed up in the GitHub repo **`Talon1019/dotfiles`**.
They're managed with the *bare git repo* method: a bare repo lives in `~/.dotfiles`
and its files are checked out straight into your home directory.

## One-time thing you must do first: give the new machine access

The repo is private, so a fresh machine needs an SSH key to pull it.

1. On the new machine, generate a key:
   ```bash
   ssh-keygen -t ed25519 -C "talonbalcom9@gmail.com"
   ```
2. Copy the key to GitHub (click `G` in the top-right, go to **Settings → SSH and GPG keys → New SSH key**), and paste the contents of:
   ```bash
   cat ~/.ssh/id_ed25519.pub
   ```

## Then install the dotfiles

```bash
# 1. Make sure git and curl are installed
#    (Arch/CachyOS: sudo pacman -S --needed git curl)

# 2. Grab the repo as a bare repo
git clone --bare git@github.com:Talon1019/dotfiles.git $HOME/.dotfiles

# 3. Define a shortcut so you don't need to type the long flags every time
echo "alias config='/usr/bin/git --git-dir=\$HOME/.dotfiles --work-tree=\$HOME'" >> ~/.bashrc
source ~/.bashrc

# 4. Pull your dotfiles into the home directory
config checkout
config config --local status.showUntrackedFiles no
```

> If step 4 errors with "already exists" (because a default config file sits in the way),
> move that file aside: `mv ~/.config/<file> ~/.config/<file>.bak` and re-run the checkout.

## Daily use on an existing machine

- **Back up any current config**: edit files as normal, then
  ```bash
  config add -A && config commit -m "message" && config push
  ```
- **Pull a fresh copy of a config you changed on another machine**:
  ```bash
  config pull
  ```