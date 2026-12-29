# dotfiles

Shell (zsh, oh-my-zsh, powerlevel10k) and VS Code settings for macOS and Linux.

```
git clone git@github.com:ThibautBeck1/dotfiles.git ~/dotfiles && ~/dotfiles/scripts/install.sh
```

`install.sh` installs what is missing (oh-my-zsh, theme, plugins, fonts, VS Code extensions), links the files into place (backing up existing ones), and runs again after every `git pull`. Machine-only shell settings go in `~/.zshrc.local`.
