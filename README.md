# dotfiles

Personal configuration files for Fedora KDE Plasma workstations, managed with chezmoi

## Inventory

| Area  | Files |
|-------|------------------------------------------------------------|
| Shell | `~/.bashrc` (stock Fedora), modular config in `~/.bashrc.d/` |
| Git   | `~/.gitconfig` (templated), global ignore in `~/.config/git/ignore` |
| SSH   | `~/.ssh/config` (config only, never keys) |

## Bootstrap a new machine

Prerequisites: Fedora with `git` and `chezmoi` installed.

```bash
sudo dnf install -y git chezmoi
chezmoi --source ~/Projrcts/github.com/robertheenanj/dotfiles \
  init --apply https://github.com/robertheenanj/dotfiles.git
```

After generating an SSH key and adding it to GitHub, switch remote to SSH:

```bash
chezmoi cd
git remote set-url origin git@github.com:robertheenanj/dotfiles.git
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

| file | function |
| ------------------------ | ----------------------------------- |
| .chezmoi.toml.tmpl | chezmoi config and template data |
| .chezmoiignore | repo files that are not deployed to $HOME |
| .pre-commit-config.yaml | gitleaks hook |
| dot_bashrc | ~/.bashrc |
| dot_gitconfig.tmpl | ~/.gitconfig |
| dot_config/git/ignore | ~/.config/git/ignore |
| private_dot_ssh/config | ~/.ssh/config |
