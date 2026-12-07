# Homebrew first, so its completions are on fpath before compinit runs
eval "$(/opt/homebrew/bin/brew shellenv)"

# PATH stuff
typeset -U path fpath   # drop duplicate entries (nested shells keep re-adding them)
export PATH="$HOME/work/stack/master/.bin:$PATH"
export PATH="$HOME/work/stack/master/services/travel/lavender/vendor/bin:$PATH"
export PATH="$HOME/.bun/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.cargo/bin:$PATH"
export PATH="$HOME/.opencode/bin:$PATH"
export PATH="$XDG_CONFIG_HOME/composer/vendor/bin:$PATH"

# command completion: full check at most once a day, otherwise trust the cache
autoload -Uz compinit
() {
	setopt local_options extended_glob
	local dump=${ZDOTDIR:-$HOME}/.zcompdump
	if [[ -n $dump(#qN.mh+24) ]]; then
		compinit -d $dump && touch $dump
	else
		compinit -C -d $dump
	fi
}

# substring history search
autoload -U up-line-or-beginning-search
autoload -U down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search

source "$ZDOTDIR/colors.zsh"
source "$ZDOTDIR/mappings.zsh"

for alias in $ZDOTDIR/aliases/*.zsh; do
	source "$alias"
done

for vendor_dir in $ZDOTDIR/vendor_scripts/*; do
	source "$vendor_dir/index.zsh"
done

for script in $ZDOTDIR/scripts/*.zsh; do
	source "$script"
done

# eval and source
eval "$(fnm env --use-on-cd --shell zsh)"
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"
