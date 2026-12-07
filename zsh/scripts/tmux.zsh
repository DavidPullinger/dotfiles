# lazy me... creates a bunch of tmux sessions in common directories
# each with one nvim window and one zsh window to boot
function tmx() {
	typeset -A sessions

	sessions[global]=~/work/stack/master/
	sessions[travel]=~/work/stack/master/services/travel/
	sessions[travel]=~/work/stack/master/services/travel/lavender/
	sessions[rates-manager]=~/work/stack/master/services/rates-manager/

	sessions[scratch_pad]=~/work/scratch_pad/

	sessions[config]=~/.config/

	# create sessions, and on each create a vim and zsh window
	for session in ${(k)sessions}; do
		if ! tmux has-session -t $session 2>/dev/null; then
			tmux new-session -d -s $session -c "$sessions[$session]"
			# nvim window
			tmux rename-window -t $session:0 nvim
			tmux send-keys -t $session:nvim "nvim ." C-m
			# zsh window
			tmux new-window -t $session -n zsh -c "$sessions[$session]" "zsh"
		fi
	done

	# attach to the first session
	tmux attach-session -t global
}

# fuzzy find across subdirs in ~/work and ~/personal
# create new session with the same name as selected directory
function tmux_new() {
	local exclude="node_modules|.git|target|dist|build|__pycache__|venv|.venv|.terraform|.terraform.d|.cache|.local|.cargo|.rustup|.nvm|.asdf|.pyenv|.rbenv|Library"
	local selected_dir=$(fd ".*" --type d ~/ -E "$exclude" | sed "s|$HOME/|~/|g" | fzf)
	selected_dir=${selected_dir/\~/$HOME}
	# get git worktree, if any, for the selected directory
	worktree=$(git -C "$selected_dir" rev-parse --show-toplevel 2>/dev/null)

	if [ -z "$selected_dir" ]; then
		return 0
	fi

	# prepend worktree to session name if it exists
	if [ -n "$worktree" ]; then
		session_name=$(basename "$worktree")-$(basename "$selected_dir")
	else
		session_name=$(basename "$selected_dir")
	fi
	
	# check for exact match (-t=)
	if tmux has-session -t="$session_name" 2>/dev/null; then
		tmux switch-client -t "$session_name"
		return 0
	fi

	# create the session detached so that I can call this from inside tmux
	tmux new-session -d -s "$session_name" -c "$selected_dir"

	if [ -z "$TMUX" ]; then
		tmux attach-session -t $session_name
	else
		tmux switch-client -t $session_name
	fi
}

# fuzzy find across current sessions
# if we're attached already, switch to selection
# otherwise, attach to selection
function tmux_switch() {
	current=$(tmux display-message -p '#S')
	sessions=$(tmux list-sessions -F '#S'| grep -v "^$current$")
	target=$(echo "$sessions" | fzf --reverse)

	# if we didn't select anything, exit
	if [[ -z "$target" ]]; then
		return 0
	fi

	if [ -z "$TMUX" ]; then
		tmux attach-session -t $target
	else
		tmux switch-client -t $target
	fi
}
