# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
# if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
#  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
# fi

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set Theme to Powerlevel10k
# ZSH_THEME="powerlevel10k/powerlevel10k"

ZSH_THEME=""

# Enable Autosuggestions, Syntax Highlighting, and Git shortcuts
plugins=(git zsh-autosuggestions zsh-syntax-highlighting)

source $ZSH/oh-my-zsh.sh

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
# [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh


# Initialize Zoxide
eval "$(zoxide init zsh)"

play() {
  # Your specific games and Steam App IDs
  local games=(
    "Hades:1145360"
    "Super Auto Pets:1714040"
    "The Henry Stickmin Collection:1089980"
  )

  # Launch the interactive terminal UI
  local chosen=$(printf "%s\n" "${games[@]}" | fzf --prompt="Select a Steam Game > " --height=40% --border)

  # Check if you picked something, extract the ID, and tell the Steam client to load it
  if [ -n "$chosen" ]; then
    local app_id=$(echo "$chosen" | cut -d':' -f2)
    local game_name=$(echo "$chosen" | cut -d':' -f1)
    echo "Opening $game_name..."
    open "steam://rungameid/$app_id"
  fi
}

# Aliases
alias lg='lazygit'
alias o='open'
alias n='nvim'
alias f='fzf'
alias t='tmux'
alias ta='tmux attach'
alias td='tmux detach'
alias tk='tmux kill-session'

alias ls="eza --icons=always"

# Alternate bindings
bindkey -v
bindkey '^[[Z' autosuggest-accept

# Created by `pipx` on 2026-10-27 01:40:44
export PATH="$PATH:/Users/taigu/.local/bin"

# Add ChordPro
export PATH="/opt/homebrew/opt/perl/bin:$PATH"

# Restore the last-selected Neovim config
[[ -s ~/.nvim_appname ]] && export NVIM_APPNAME=$(<~/.nvim_appname)

nvims() {
  local config statefile=~/.nvim_appname
  config=$(cd ~/.config && printf '%s\n' nvim*(/N) | fzf \
    --prompt="Neovim Config > " \
    --header="Current: ${NVIM_APPNAME:-nvim}" \
    --height=~50% --layout=reverse --border \
    --preview 'command ls -A ~/.config/{}')
  [[ -z $config ]] && return

  echo "$config" > "$statefile"
  export NVIM_APPNAME=$config
  echo "Neovim config set to: $config"
}

oddity() {
    if tmux has-session -t oddity 2>/dev/null; then
        tmux attach-session -t oddity
    else
        tmux new-session -d -s oddity -c ~/games/oddity -n nvim
        tmux send-keys -t oddity:nvim 'nvim .' C-m

        tmux new-window -t oddity -n opencode -c ~/games/oddity
        tmux send-keys -t oddity:opencode 'opencode' C-m

        tmux new-window -t oddity -n zsh -c ~/games/oddity

        tmux select-window -t oddity:nvim
        tmux attach-session -t oddity
    fi
}

ts() {
  echo "ts 🥀"
}

cx() {
  cd $@
  ls
}

# dotfiles repo
alias config='git --git-dir=$HOME/.cfg/ --work-tree=$HOME'
compdef config=git   # make tab completion work like git

# the fuck setup
eval $(thefuck --alias)

## starship prompt
eval "$(starship init zsh)"
