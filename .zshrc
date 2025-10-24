# Start Antidote
source /opt/homebrew/opt/antidote/share/antidote/antidote.zsh
antidote load

# Start starship
eval "$(starship init zsh)"

# Enable fzf integration
source <(fzf --zsh)

# Source helper files
source "$HOME/.zsh/.alias.zsh"
source "$HOME/.zsh/.function.zsh"
source "$HOME/.zsh/.secrets.zsh"

paths=(
  # Edit PATH to add .local/bin
  "$HOME/.local/bin"
  # Edit PATH to add unversioned alias for python
  "$(brew --prefix)/opt/python@3.13/libexec/bin"
)
export PATH="$(IFS=:; echo "${paths[*]}"):$PATH"

# Ensure GPG signing works properly
export GPG_TTY=$(tty)

export EDITOR="nvim"
