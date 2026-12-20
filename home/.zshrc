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
DISABLE_AUTO_TITLE="true"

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

# Let tmux control the window title when inside tmux (Oh My Zsh would otherwise
# overwrite it on every prompt with e.g. username).
[[ -n "$TMUX" ]] && DISABLE_AUTO_TITLE="true"

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
#

if command -v pyenv >/dev/null 2>&1; then
  eval "$(pyenv init --path)"
fi

plugins=(git aliases ssh-agent history history-substring-search gh fzf aws gcloud pyenv pip)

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

if [[ -e ~/.local/bin/env ]]; then
. "$HOME/.local/bin/env"
fi

export PATH="/opt/homebrew/opt/sqlite/bin:$PATH"
export NVM_DIR="$HOME/.nvm"
[ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"  # This loads nvm
[ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"  # This loads nvm bash_completion

function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	yazi "$@" --cwd-file="$tmp"
	if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
		builtin cd -- "$cwd"
	fi
	rm -f -- "$tmp"
}
export EDITOR=nvim

# setup fzf key bindings and fuzzy completion
# more details at https://www.youtube.com/watch?v=mmqDYw9C30I
eval "$(fzf --zsh)"

# easy alias integrating nvim and fzf . ref : https://www.youtube.com/watch?v=oTNRvnQLLLs
alias nvz='nvim $(fzf -m --preview="bat --color=always --style=header,grid --line-range :500 {}")'

# --- setup fzf theme ---
fg="#CBE0F0"
bg="#011628"
bg_highlight="#143652"
purple="#B388FF"
blue="#06BCE4"
cyan="#2CF9ED"

export FZF_DEFAULT_OPTS="--color=fg:${fg},bg:${bg},hl:${purple},fg+:${fg},bg+:${bg_highlight},hl+:${purple},info:${blue},prompt:${cyan},pointer:${cyan},marker:${cyan},spinner:${cyan},header:${cyan}"

# -- Use fd instead of fzf --

export FZF_DEFAULT_COMMAND="fd --hidden --no-ignore --strip-cwd-prefix --exclude .git"
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND="fd --type=d --hidden --strip-cwd-prefix --exclude .git"

# Use fd (https://github.com/sharkdp/fd) for listing path candidates.
# - The first argument to the function ($1) is the base path to start traversal
# - See the source code (completion.{bash,zsh}) for the details.
_fzf_compgen_path() {
  fd --hidden --exclude .git . "$1"
}

# Use fd to generate the list for directory completion
_fzf_compgen_dir() {
  fd --type=d --hidden --exclude .git . "$1"
}


source ~/github/env-setup/fzf-git.sh/fzf-git.sh

show_file_or_dir_preview="if [ -d {} ]; then eza --tree --color=always {} | head -200; else bat -n --color=always --line-range :500 {}; fi"

export FZF_CTRL_T_OPTS="--preview '$show_file_or_dir_preview'"
export FZF_ALT_C_OPTS="--preview 'eza --tree --color=always {} | head -200'"

# Advanced customization of fzf options via _fzf_comprun function
# - The first argument to the function is the name of the command.
# - You should make sure to pass the rest of the arguments to fzf.
_fzf_comprun() {
  local command=$1
  shift

  case "$command" in
    cd)           fzf --preview 'eza --tree --color=always {} | head -200' "$@" ;;
    export|unset) fzf --preview "eval 'echo \${}'"         "$@" ;;
    ssh)          fzf --preview 'dig {}'                   "$@" ;;
    *)            fzf --preview "$show_file_or_dir_preview" "$@" ;;
  esac
}

alias cat="bat"

# ref: https://github.com/eza-community/eza
alias ls="eza --icons=always --grid --group-directories-first"
alias ll="eza --icons=always -l -t modified"

# Initializing zoxide for zsh shell
# ref : https://www.youtube.com/watch?v=aghxkpyRVDY
# NOTE: do NOT use --cmd cd. Overriding cd makes `cd <name>` frecency-jump to
# whatever zoxide ranks highest (e.g. a different worktree), which breaks scripts
# and agents that rely on literal relative cd. Jump with `z <name>`, pick with `zi`.
export _ZO_DOCTOR=0          # silence the init-placement warning
eval "$(zoxide init zsh)"

# tmux aliases
alias tm="tmux"
alias tml="tmux ls"
alias tma="tmux attach-session -t"
alias tmn="tmux new-session -s"
alias tsp="tmux select-pane -T"

# duplicate existing session into another window, so you can reuse same panes
alias tmd="tmux new-session -t"

# moving tmux's storage path into your private home directory where macOS isn't allowed to touch
export TMUX_TMPDIR=~/.tmux/tmp

# git aliases
alias lg="lazygit"
alias gs="git status"
alias gd="git diff"

# useful alias to find a file and open in nvim
# ref : https://www.youtube.com/shorts/K1FxGIG_lcA
alias v=" fd --type f --hidden --exclude .git | fzf-tmux -p --reverse | xargs nvim"

# alias to open any file using Preview app on Mac
alias preview="open -a Preview"

#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"

 export JAVA_HOME=`sdk home java 25.0.1-tem`

 export GOPATH=~/.local/bin

# install terraform auto-complete
autoload -U +X bashcompinit && bashcompinit
complete -o nospace -C /opt/homebrew/bin/terraform terraform

 # hide all node warnings about punycode deprecation since node 21
 export NODE_NO_WARNINGS=1

 # aicommit2 configuration
if command -v aicommit2 >/dev/null 2>&1; then
  aicommit2 config set OLLAMA.host=http://localhost:11434
  aicommit2 config set OLLAMA.model=deepseek-r1:latest
  aicommit2 config set OLLAMA.numCtx=4096
  aicommit2 config set type="conventional"
fi


#set Lazygit config directory
export XDG_CONFIG_HOME="$HOME/.config"

source ~/dotfiles/home/supabase-completion.sh
export PATH=$HOME/.local/bin:$HOME/Library/Python/3.14/lib/python/site-packages:$HOME/.bun/bin:$PATH

export CLAUDE_CODE_NO_FLICKER=1
alias claude="${HOME}/.local/bin/claude"

USE_BUILTIN_RIPGREP=1
alias codexd="codex --dangerously-bypass-approvals-and-sandbox"
alias geminid="gemini --yolo"
alias clauded="claude --permission-mode auto --model opus --remote-control --name $(basename $PWD)-$(rfleet print workspace-name)"
export CLAUDE_CODE_DISABLE_TERMINAL_TITLE=1

if command -v rfleet >/dev/null 2>&1; then
  source <(rfleet completion zsh)
fi

export REX_FILE="${HOME}/Library/Application Support/com.superlogical.rex/RexServer/Versions/Current/Rex Server.app/Contents/MacOS/rex"
if [[ -f "$REX_FILE" ]]; then
source <("${REX_FILE}" completion zsh)
fi
export RTK_HOOK_AUDIT=1

# hunk related alias
alias hd="hunk diff"
alias hdw="hunk diff --watch"

# The next line updates PATH for the Google Cloud SDK.
if [ -f '${HOME}/google-cloud-sdk/path.zsh.inc' ]; then . '${HOME}/google-cloud-sdk/path.zsh.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '${HOME}/google-cloud-sdk/completion.zsh.inc' ]; then . '${HOME}/google-cloud-sdk/completion.zsh.inc'; fi

#direnv
if command -v direnv >/dev/null 2>&1; then
  eval "$(direnv hook zsh)"
fi

#Make python3 as alias for python
if command -v python3 >/dev/null 2>&1; then
  alias python="python3"
fi

if command -v pip3 >/dev/null 2>&1; then
  alias pip="pip3"
fi

export NVM_DIR="$HOME/.nvm"
[ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"  # This loads nvm
[ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"  # This loads nvm bash_completion


if [ -f '${HOME}/.cargo/env' ]; then source '${HOME}/.cargo/env'; fi
export ENABLE_LSP_TOOLS=1

export PATH="$PATH:/Applications/Visual Studio Code.app/Contents/Resources/app/bin"

~/dotfiles/home/set-tmux-pane-title.sh

# create a section which allows you to have company specific zshrc script which is sourced at the end.
if [ -f "$HOME/.company" ]; then
  export COMPANY_NAME=$(cat $HOME/.company)
else
  echo "create a file $HOME/.company with name of the company and create company specific zshrc file in $HOME/zshrc_<companyName>"
fi

if [[ -n $COMPANY_NAME ]]; then
  if [ -f "${HOME}/.zshrc_${COMPANY_NAME}" ]; then source "${HOME}/.zshrc_${COMPANY_NAME}"; fi
fi

export PATH="${HOME}/.local/bin:$PATH"
