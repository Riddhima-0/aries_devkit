#!/usr/bin/env bash

# 1. Accept one argument: path to a Git repo
REPO_PATH="${1:-.}"  #    Default to current directory if no argument is given

# 2. Check if the path contains a .git/ folder
if [ ! -d "$REPO_PATH/.git" ]; then
	echo " [ERROR] '$REPO_PATH' is not a Git repository (no .git/ folder found)."
	exit 1
fi

# 3.

# - current branch name
BRANCH=$(git branch --show-current)
echo "Current branch: $BRANCH"
echo " "

# - last 5 commit messages
echo "---Last 5 Commits ---"
git log --oneline -5
echo " "

# - number of uncommitted changes
CHANGES=$(git status --short | wc -l)
echo "Uncommited changes: $CHANGES file(s)"
echo" "

# 4. Print 'Done.'
echo "Done"

