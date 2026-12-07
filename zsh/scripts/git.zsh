# will stash changes, if any, before executing closure
# thereafter, will pop these from the stash
#
# TODO: maybe only stash and pop if the closure fails
git_safe_exec() {
	has_changes=$(git status --porcelain --untracked-files=no)
	
	if [[ -n $has_changes ]]; then
		git stash push -q -m "safe_exec: temporarily stashed for command"

		trap 'git stash pop -q && exit' SIGINT
		trap 'git stash pop -q && exit' EXIT
	fi

	"$@"
	local exit_code=$?

	# trap 'git stash pop -q' SIGINT
	# trap 'git stash pop -q' EXIT

	return $exit_code
}

git_pull() {
	git pull origin $(git branch --show-current) --rebase
}
git_pull_safe() {
	git_safe_exec git_pull
}

# git_new() {
# 	read "branch?Enter new git worktree: "
# 	main_branch=$(git symbolic-ref refs/remotes/origin/HEAD | sed 's,.*/,,')
# 	repo_root=$(git rev-parse --show-toplevel)
#
# 	if [ -n "$branch" ]; then
# 		(git switch $main_branch && \
# 		git pull origin $main_branch --rebase && \
# 		git worktree add -b "$branch" $repo_root/../branches/"$branch" HEAD &&
# 		cd $repo_root/../branches/"$branch"
# 		) || read # if anything goes wrong, just allow us to read the error
# 	else
# 		echo "No branch entered. Press Enter to exit..."; read
# 	fi
# }

git_new() {
	read "branch?Enter new git branch: "

	if [ -n "$branch" ]; then
		(git switch master && \
		git pull origin master && \
		git checkout -b "$branch") || read # if anything goes wrong, just allow us to read the error
	else
		echo "No branch entered. Press Enter to exit..."; read
	fi
}
git_new_safe() {
	git_safe_exec git_new
}

git_switch() {
	current=$(git branch --show-current)
	selected=$(git branch | rg --invert-match '\*' | tr -d ' ' | sed 's/+/[🌲] /' | fzf --reverse --header "Switch branch (current: $current)")

	selected=$(echo $selected | awk '{ print $NF }')

	if [ -n "$selected" ]; then
		git switch $selected || read
	else
		echo "No branch entered. Press Enter to exit..."; read
	fi
}

git_switch_safe() {
	git_safe_exec git_switch
}

# previews each entry in the stash and allows you to evict entries
git_stash_clean() {
	local stash_count
	stash_count=$(git stash list | wc -l | tr -d ' ')

	if [[ $stash_count -eq 0 ]]; then
		echo "No stashes found."
		return 0
	fi

	# Loop backwards to prevent index shifting when dropping
	for (( i = stash_count - 1; i >= 0; i-- )); do
		echo -e "\n========================================"
		echo " Reviewing stash@{$i}"
		echo "========================================"

		git stash show -p "stash@{$i}"

		printf "\nDrop stash@{%d}? (y/N): " "$i"

		# force read to take input directly from the terminal, ignoring any pager leftover state
		read -r ans < /dev/tty

		if [[ "$ans" == [yY]* ]]; then
			git stash drop "stash@{$i}"
		else
			echo "Keeping stash@{$i}."
		fi
	done

	echo -e "\nDone reviewing stashes."
}
