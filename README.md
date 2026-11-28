# dotfiles

- Personal configuration files for Fedora KDE Plasma workstations, managed with chezmoi

## Inventory

| Area | Files |
| --- | --- |
| Shell | `~/.bashrc` (stock Fedora), modular config in `~/.bashrc.d/` |
| Prompt | `~/.config/starship.toml` |
| Git | `~/.gitconfig` (templated), global ignore in `~/.config/git/ignore` |
| SSH | `~/.ssh/config` (config only, never keys) |

## Bootstrap a new machine

- Prerequisites: Fedora with `git` and `chezmoi` installed.

```bash
sudo dnf install -y git chezmoi
chezmoi --source ~/Projrcts/github.com/robertheenanj/dotfiles \
  init --apply https://github.com/robertheenanj/dotfiles.git
```

- After generating an SSH key and adding it to GitHub, switch remote to SSH:

```bash
chezmoi cd
git remote set-url origin git@github.com:robertheenanj/dotfiles.git
```

## Shell tool

- The shell config expects these tools
- Each file in ~/.bashrc.d/checks that its tool is installed

|    Tool     | Purpose |
|-------------|------------------------------------------------------------------|
|  starship   | Prompt with user, host, container, git, sudo, and time/date    |
|     fzf     | Fuzzy finder ( `Ctrl + R` history, `Ctrl + T` files, `Alt + C` dirs) |
|   zoxide    | Smarter cd (`z`, `z1`)                                             |
|     eza     | `ls` replacemet with git status                                  |
|     bat     | `cat` with syntax highlighting                                   |
| ripgrep, fd | fast search for file contents and names                        |

```bash
sudo dnf install fzf zoxide eza bat ripgrep fd-find
sudo dnf copr enable atime/starship
sudo dnf install starship
```

## Daily workflow

```bash
chezmoi edit ~/.gitconfig # edit source files
chezmoi diff              # preview changes
chezmoi apply             # write changes to $HOME
chezmoi re-add            # pull in edits made directly to target files
```

## Conventions

- Machine-specific values (name, email, home directory) come from templates
- Shell additions go in `~/.bashrc.d/` as one small per tool, not in `.bashrc`
- Scanned by a [gitleaks](https://github.com/gitleaks/gitleaks) pre-commit hook.
- Commits are signed with SSH

## Repo layout

| file | deploys to |
| ----------- | ---------- |
| .chezmoi.toml.tmpl | chezmoi config and template data |
| .chezmoiignore | repo files that are not deployed to $HOME |
| .pre-commit-config.yaml | gitleaks hook |
| dot_bashrc | ~/.bashrc |
| dot_bashrc.d/00-history.sh | command history |
| dot_bashrc.d/10-aliases.sh | aliases |
| dot_bashrc.d/20-fzf.sh | fuzzy finder |
| dot_bashrc.d/80-zoxide | zoxide init |
| dot_bashrc.d/90-starship.sh | starship prompt init |
| dot_config/starship.toml | `/.config/git/ignore` |
| dot_gitconfig.tmpl | ~/.gitconfig |
| dot_config/git/ignore | ~/.config/git/ignore |
| private_dot_ssh/config | ~/.ssh/config |
