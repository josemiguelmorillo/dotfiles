# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="robbyrussell"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git)

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

# Created by `pipx` on 2024-11-11 11:02:53
export PATH="$PATH:$HOME/.local/bin"
# export PYENV_ROOT="$HOME/.pyenv"
# if command -v pyenv >/dev/null 2>&1; then
#     [[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
#     eval "$(pyenv init -)"
# fi
#
export PYENV_ROOT="$HOME/.pyenv"
[[ -d "$PYENV_ROOT/bin" ]] && export PATH="$PYENV_ROOT/bin:$PATH"

export NVM_DIR="$HOME/.nvm"

nvm() {
  unset -f nvm node npm npx
  [ -s "$NVM_DIR/nvm.sh" ] && source "$NVM_DIR/nvm.sh"
  nvm "$@"
}

node() {
  unset -f nvm node npm npx
  [ -s "$NVM_DIR/nvm.sh" ] && source "$NVM_DIR/nvm.sh"
  node "$@"
}

npm() {
  unset -f nvm node npm npx
  [ -s "$NVM_DIR/nvm.sh" ] && source "$NVM_DIR/nvm.sh"
  npm "$@"
}

npx() {
  unset -f nvm node npm npx
  [ -s "$NVM_DIR/nvm.sh" ] && source "$NVM_DIR/nvm.sh"
  npx "$@"
}

export PATH="/opt/homebrew/opt/ruby/bin:$PATH"
export CHROME_EXECUTABLE="/Applications/Google Chrome Dev.app/Contents/MacOS/Google Chrome Dev"

export CODEX_HOME="$HOME/.codex"

### MANAGED BY RANCHER DESKTOP START (DO NOT EDIT)
export PATH="/Users/josemiguelmorillo/.rd/bin:$PATH"
### MANAGED BY RANCHER DESKTOP END (DO NOT EDIT)
#
if command -v zoxide >/dev/null 2>&1; then
    eval "$(zoxide init zsh)"
fi

# tmux helpers
_tmux_project_dir() {
    git rev-parse --show-toplevel 2>/dev/null || pwd
}

_tmux_project_session_name() {
    local project_dir
    local project_name

    project_dir="$(_tmux_project_dir)"
    project_name="${project_dir:t}"
    print -r -- "${project_name//[^[:alnum:]_.-]/_}"
}

_require_fzf() {
    local helper_name="$1"

    if ! command -v fzf >/dev/null 2>&1; then
        print -u2 "$helper_name requires fzf. Install it with: brew install fzf"
        return 1
    fi
}

# Fuzzy-search shell history and load the selection onto the edit line.
fh() {
    _require_fzf fh || return

    local selected
    selected="$(fc -rl 1 | fzf --no-sort --query="$LBUFFER" | sed -E 's/^[[:space:]]*[0-9]+[[:space:]]+//')" || return
    [[ -z "$selected" ]] && return

    print -z -- "$selected"
}

t() {
    local project_dir
    local session_name

    project_dir="$(_tmux_project_dir)"
    session_name="$(_tmux_project_session_name)"

    if [[ -n "$TMUX" ]]; then
        tmux has-session -t "$session_name" 2>/dev/null || tmux new-session -d -s "$session_name" -c "$project_dir"
        tmux switch-client -t "$session_name"
        return
    fi

    tmux new-session -A -s "$session_name" -c "$project_dir"
}

ta() {
    _require_fzf ta || return

    local session_name
    session_name="$(tmux list-sessions -F '#S' 2>/dev/null | fzf --prompt='tmux session> ')" || return
    [[ -z "$session_name" ]] && return

    if [[ -n "$TMUX" ]]; then
        tmux switch-client -t "$session_name"
        return
    fi

    tmux attach-session -t "$session_name"
}

tk() {
    _require_fzf tk || return

    local session_name
    session_name="$(tmux list-sessions -F '#S' 2>/dev/null | fzf --prompt='kill tmux session> ')" || return
    [[ -z "$session_name" ]] && return

    tmux kill-session -t "$session_name"
}

tl() {
    tmux list-sessions
}

if [[ -n "$GHOSTTY_RESOURCES_DIR" ]]; then
    source "$GHOSTTY_RESOURCES_DIR/shell-integration/zsh/ghostty-integration"
fi
export PATH="/opt/homebrew/opt/libpq/bin:$PATH"

alias gfc='git fa && git cleanup'


# Added by Antigravity CLI installer
export PATH="/Users/josemiguelmorillo/.local/bin:$PATH"
alias fabric='fabric-ai'
export CUSTOM_PATTERNS_DIRECTORY="$HOME/.config/fabric/custom-patterns"


ai() {
    if [ "$#" -eq 0 ]; then
        echo 'Usage: fabric "your question"' >&2
        return 1
    fi

    printf '%s\n' "$*" | command fabric-ai --stream --pattern ai
}

aid() {
    if [ "$#" -eq 0 ]; then
        echo 'Usage: fabric "your question"' >&2
        return 1
    fi

    printf '%s\n' "$*" | command fabric-ai --stream --pattern detailed_ai
}

casual() {
    if [ "$#" -eq 0 ]; then
        echo 'Usage: casual "your text"' >&2
        return 1
    fi

    printf '%s\n' "$*" | command fabric-ai --stream --pattern edit_text_casual | tee >(pbcopy)
}

neutral() {
    if [ "$#" -eq 0 ]; then
        echo 'Usage: neutral "your text"' >&2
        return 1
    fi

    printf '%s\n' "$*" | command fabric-ai --stream --pattern edit_text_neutral | tee >(pbcopy)
}

# Added by LM Studio CLI (lms)
export PATH="$PATH:/Users/josemiguelmorillo/.lmstudio/bin"
# End of LM Studio CLI section
#
#
export CONFLUENCE_EMAIL=josemiguel.morillo@tifin.com
export CONFLUENCE_API_TOKEN="$(security find-generic-password -a "$USER" -s confluence-api-token -w 2>/dev/null)"
export PATH="$HOME/.local/bin:$PATH"

export EDITOR=vim
export VISUAL=vim

[[ -t 0 ]] && stty status undef
